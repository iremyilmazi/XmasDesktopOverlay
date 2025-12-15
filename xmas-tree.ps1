# xmas-tree.ps1 (Realistic)
# Ctrl + Alt + T -> Toggle
# Run:
# powershell -STA -NoProfile -ExecutionPolicy Bypass -File "C:\...\xmas-tree.ps1"

Add-Type -AssemblyName PresentationFramework,PresentationCore,WindowsBase

Add-Type @"
using System;
using System.Runtime.InteropServices;

public static class Win32 {
  [DllImport("user32.dll")] public static extern bool RegisterHotKey(IntPtr hWnd,int id,uint fsModifiers,uint vk);
  [DllImport("user32.dll")] public static extern bool UnregisterHotKey(IntPtr hWnd,int id);

  [DllImport("user32.dll")] public static extern int GetWindowLong(IntPtr hWnd,int nIndex);
  [DllImport("user32.dll")] public static extern int SetWindowLong(IntPtr hWnd,int nIndex,int dwNewLong);

  public const int WM_HOTKEY = 0x0312;
  public const uint MOD_ALT = 0x0001;
  public const uint MOD_CONTROL = 0x0002;

  public const int GWL_EXSTYLE = -20;
  public const int WS_EX_TRANSPARENT = 0x20;
  public const int WS_EX_LAYERED = 0x80000;
  public const int WS_EX_TOOLWINDOW = 0x80;
}
"@

$HOTKEY_ID = 1
$VK_T = 0x54  # T

function Get-RealisticTreeXaml([string]$pfx) {
@"
<Canvas x:Name="${pfx}Root" Width="220" Height="300" Background="Transparent">

  <Canvas.Resources>
    <LinearGradientBrush x:Key="${pfx}Needles1" StartPoint="0,0" EndPoint="1,1">
      <GradientStop Color="#0E5A2E" Offset="0.0"/>
      <GradientStop Color="#1A7C42" Offset="0.55"/>
      <GradientStop Color="#0A3B1E" Offset="1.0"/>
    </LinearGradientBrush>
    <LinearGradientBrush x:Key="${pfx}Needles2" StartPoint="0,0" EndPoint="1,1">
      <GradientStop Color="#0C4E28" Offset="0.0"/>
      <GradientStop Color="#177A40" Offset="0.55"/>
      <GradientStop Color="#083018" Offset="1.0"/>
    </LinearGradientBrush>
    <LinearGradientBrush x:Key="${pfx}Needles3" StartPoint="0,0" EndPoint="1,1">
      <GradientStop Color="#0B4624" Offset="0.0"/>
      <GradientStop Color="#146E3A" Offset="0.55"/>
      <GradientStop Color="#062713" Offset="1.0"/>
    </LinearGradientBrush>

    <LinearGradientBrush x:Key="${pfx}Trunk" StartPoint="0,0" EndPoint="1,0">
      <GradientStop Color="#5A3618" Offset="0"/>
      <GradientStop Color="#7A4A21" Offset="0.5"/>
      <GradientStop Color="#3E250F" Offset="1"/>
    </LinearGradientBrush>

    <LinearGradientBrush x:Key="${pfx}Snow" StartPoint="0,0" EndPoint="0,1">
      <GradientStop Color="#FFFFFF" Offset="0"/>
      <GradientStop Color="#EAF3FF" Offset="0.55"/>
      <GradientStop Color="#D7E7FF" Offset="1"/>
    </LinearGradientBrush>
  </Canvas.Resources>

  <Ellipse Width="150" Height="190" Opacity="0.18" Fill="#000000" Canvas.Left="35" Canvas.Top="85">
    <Ellipse.Effect><BlurEffect Radius="16"/></Ellipse.Effect>
  </Ellipse>

  <Rectangle Width="38" Height="50" RadiusX="7" RadiusY="7" Fill="{DynamicResource ${pfx}Trunk}" Canvas.Left="91" Canvas.Top="238">
    <Rectangle.Effect><DropShadowEffect BlurRadius="10" ShadowDepth="2" Opacity="0.35"/></Rectangle.Effect>
  </Rectangle>

  <Path Data="M110,38 C88,60 60,92 48,122 L172,122 C160,92 132,60 110,38 Z" Fill="{DynamicResource ${pfx}Needles1}">
    <Path.Effect><DropShadowEffect BlurRadius="8" ShadowDepth="2" Opacity="0.25"/></Path.Effect>
  </Path>

  <Path Data="M110,70 C82,95 48,128 36,172 L184,172 C172,128 138,95 110,70 Z" Fill="{DynamicResource ${pfx}Needles2}">
    <Path.Effect><DropShadowEffect BlurRadius="9" ShadowDepth="2" Opacity="0.25"/></Path.Effect>
  </Path>

  <Path Data="M110,108 C78,138 40,178 25,232 L195,232 C180,178 142,138 110,108 Z" Fill="{DynamicResource ${pfx}Needles3}">
    <Path.Effect><DropShadowEffect BlurRadius="10" ShadowDepth="2" Opacity="0.25"/></Path.Effect>
  </Path>

  <Path Data="M110,42 C95,62 75,92 66,120 L96,120 C102,90 106,64 110,42 Z" Opacity="0.16" Fill="#FFFFFF"/>

  <Path Data="M62,120 C85,108 95,112 110,116 C128,120 138,112 158,120 C147,128 130,132 110,132 C90,132 73,128 62,120 Z"
        Fill="{DynamicResource ${pfx}Snow}" Opacity="0.85"><Path.Effect><BlurEffect Radius="0.6"/></Path.Effect></Path>
  <Path Data="M50,170 C78,156 92,160 110,165 C131,171 143,160 170,170 C156,182 137,188 110,188 C83,188 64,182 50,170 Z"
        Fill="{DynamicResource ${pfx}Snow}" Opacity="0.82"><Path.Effect><BlurEffect Radius="0.7"/></Path.Effect></Path>
  <Path Data="M40,230 C75,212 92,218 110,224 C132,232 146,218 180,230 C162,244 141,252 110,252 C79,252 58,244 40,230 Z"
        Fill="{DynamicResource ${pfx}Snow}" Opacity="0.78"><Path.Effect><BlurEffect Radius="0.9"/></Path.Effect></Path>

  <Polygon x:Name="${pfx}Star" Fill="#FFD766" Stroke="#FFF3B5" StrokeThickness="1"
           Points="110,10 117,27 136,27 121,38 128,56 110,45 92,56 99,38 84,27 103,27">
    <Polygon.Effect><DropShadowEffect BlurRadius="18" ShadowDepth="0" Opacity="0.8"/></Polygon.Effect>
  </Polygon>

  <Ellipse x:Name="${pfx}H1" Width="20" Height="20" Opacity="0.22" Fill="#FF4D4D" Canvas.Left="73" Canvas.Top="113"><Ellipse.Effect><BlurEffect Radius="7"/></Ellipse.Effect></Ellipse>
  <Ellipse x:Name="${pfx}B1" Width="10" Height="10" Fill="#FF4D4D" Opacity="0.65" Canvas.Left="78" Canvas.Top="118"/>
  <Ellipse x:Name="${pfx}H2" Width="20" Height="20" Opacity="0.20" Fill="#4DFF88" Canvas.Left="127" Canvas.Top="113"><Ellipse.Effect><BlurEffect Radius="7"/></Ellipse.Effect></Ellipse>
  <Ellipse x:Name="${pfx}B2" Width="10" Height="10" Fill="#4DFF88" Opacity="0.62" Canvas.Left="132" Canvas.Top="118"/>
  <Ellipse x:Name="${pfx}H3" Width="20" Height="20" Opacity="0.20" Fill="#4DB8FF" Canvas.Left="100" Canvas.Top="135"><Ellipse.Effect><BlurEffect Radius="7"/></Ellipse.Effect></Ellipse>
  <Ellipse x:Name="${pfx}B3" Width="10" Height="10" Fill="#4DB8FF" Opacity="0.62" Canvas.Left="105" Canvas.Top="140"/>
  <Ellipse x:Name="${pfx}H4" Width="22" Height="22" Opacity="0.20" Fill="#FFB84D" Canvas.Left="54" Canvas.Top="162"><Ellipse.Effect><BlurEffect Radius="8"/></Ellipse.Effect></Ellipse>
  <Ellipse x:Name="${pfx}B4" Width="11" Height="11" Fill="#FFB84D" Opacity="0.62" Canvas.Left="60" Canvas.Top="168"/>
  <Ellipse x:Name="${pfx}H5" Width="22" Height="22" Opacity="0.20" Fill="#C44DFF" Canvas.Left="144" Canvas.Top="162"><Ellipse.Effect><BlurEffect Radius="8"/></Ellipse.Effect></Ellipse>
  <Ellipse x:Name="${pfx}B5" Width="11" Height="11" Fill="#C44DFF" Opacity="0.62" Canvas.Left="150" Canvas.Top="168"/>
  <Ellipse x:Name="${pfx}H6" Width="22" Height="22" Opacity="0.20" Fill="#4DFFDA" Canvas.Left="102" Canvas.Top="186"><Ellipse.Effect><BlurEffect Radius="8"/></Ellipse.Effect></Ellipse>
  <Ellipse x:Name="${pfx}B6" Width="11" Height="11" Fill="#4DFFDA" Opacity="0.62" Canvas.Left="108" Canvas.Top="192"/>
  <Ellipse x:Name="${pfx}H7" Width="24" Height="24" Opacity="0.20" Fill="#FF4D4D" Canvas.Left="42" Canvas.Top="204"><Ellipse.Effect><BlurEffect Radius="9"/></Ellipse.Effect></Ellipse>
  <Ellipse x:Name="${pfx}B7" Width="12" Height="12" Fill="#FF4D4D" Opacity="0.62" Canvas.Left="48" Canvas.Top="210"/>
  <Ellipse x:Name="${pfx}H8" Width="24" Height="24" Opacity="0.20" Fill="#4DFF88" Canvas.Left="156" Canvas.Top="204"><Ellipse.Effect><BlurEffect Radius="9"/></Ellipse.Effect></Ellipse>
  <Ellipse x:Name="${pfx}B8" Width="12" Height="12" Fill="#4DFF88" Opacity="0.62" Canvas.Left="162" Canvas.Top="210"/>

</Canvas>
"@
}

function New-XmasTreeWindow {
  $t1 = Get-RealisticTreeXaml "T1"
  $t2 = Get-RealisticTreeXaml "T2"
  $t3 = Get-RealisticTreeXaml "T3"

  $xaml = @"
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Width="380" Height="310"
        WindowStyle="None"
        AllowsTransparency="True"
        Background="Transparent"
        Topmost="True"
        ShowInTaskbar="False">

  <Window.Resources>
    <Storyboard x:Key="Ambient" RepeatBehavior="Forever" AutoReverse="True">
      <DoubleAnimation Storyboard.TargetName="Glow1" Storyboard.TargetProperty="Opacity" From="0.05" To="0.20" Duration="0:0:1.6" BeginTime="0:0:0.0"/>
      <DoubleAnimation Storyboard.TargetName="Glow2" Storyboard.TargetProperty="Opacity" From="0.04" To="0.18" Duration="0:0:1.6" BeginTime="0:0:0.35"/>
      <DoubleAnimation Storyboard.TargetName="Glow3" Storyboard.TargetProperty="Opacity" From="0.04" To="0.16" Duration="0:0:1.6" BeginTime="0:0:0.7"/>
    </Storyboard>

    <Storyboard x:Key="Bulbs" RepeatBehavior="Forever" AutoReverse="True">
      <!-- T1 -->
      <DoubleAnimation Storyboard.TargetName="T1B1" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.55" BeginTime="0:0:0.00"/>
      <DoubleAnimation Storyboard.TargetName="T1H1" Storyboard.TargetProperty="Opacity" From="0.05" To="0.40" Duration="0:0:0.55" BeginTime="0:0:0.00"/>
      <DoubleAnimation Storyboard.TargetName="T1B2" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.60" BeginTime="0:0:0.10"/>
      <DoubleAnimation Storyboard.TargetName="T1H2" Storyboard.TargetProperty="Opacity" From="0.05" To="0.38" Duration="0:0:0.60" BeginTime="0:0:0.10"/>
      <DoubleAnimation Storyboard.TargetName="T1B3" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.65" BeginTime="0:0:0.20"/>
      <DoubleAnimation Storyboard.TargetName="T1H3" Storyboard.TargetProperty="Opacity" From="0.05" To="0.38" Duration="0:0:0.65" BeginTime="0:0:0.20"/>
      <DoubleAnimation Storyboard.TargetName="T1B4" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.62" BeginTime="0:0:0.30"/>
      <DoubleAnimation Storyboard.TargetName="T1H4" Storyboard.TargetProperty="Opacity" From="0.05" To="0.36" Duration="0:0:0.62" BeginTime="0:0:0.30"/>
      <DoubleAnimation Storyboard.TargetName="T1B5" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.58" BeginTime="0:0:0.42"/>
      <DoubleAnimation Storyboard.TargetName="T1H5" Storyboard.TargetProperty="Opacity" From="0.05" To="0.36" Duration="0:0:0.58" BeginTime="0:0:0.42"/>
      <DoubleAnimation Storyboard.TargetName="T1B6" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.70" BeginTime="0:0:0.52"/>
      <DoubleAnimation Storyboard.TargetName="T1H6" Storyboard.TargetProperty="Opacity" From="0.05" To="0.36" Duration="0:0:0.70" BeginTime="0:0:0.52"/>
      <DoubleAnimation Storyboard.TargetName="T1B7" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.56" BeginTime="0:0:0.22"/>
      <DoubleAnimation Storyboard.TargetName="T1H7" Storyboard.TargetProperty="Opacity" From="0.05" To="0.34" Duration="0:0:0.56" BeginTime="0:0:0.22"/>
      <DoubleAnimation Storyboard.TargetName="T1B8" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.68" BeginTime="0:0:0.34"/>
      <DoubleAnimation Storyboard.TargetName="T1H8" Storyboard.TargetProperty="Opacity" From="0.05" To="0.34" Duration="0:0:0.68" BeginTime="0:0:0.34"/>

      <!-- T2 -->
      <DoubleAnimation Storyboard.TargetName="T2B1" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.58" BeginTime="0:0:0.12"/>
      <DoubleAnimation Storyboard.TargetName="T2H1" Storyboard.TargetProperty="Opacity" From="0.05" To="0.38" Duration="0:0:0.58" BeginTime="0:0:0.12"/>
      <DoubleAnimation Storyboard.TargetName="T2B2" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.66" BeginTime="0:0:0.22"/>
      <DoubleAnimation Storyboard.TargetName="T2H2" Storyboard.TargetProperty="Opacity" From="0.05" To="0.36" Duration="0:0:0.66" BeginTime="0:0:0.22"/>
      <DoubleAnimation Storyboard.TargetName="T2B3" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.62" BeginTime="0:0:0.34"/>
      <DoubleAnimation Storyboard.TargetName="T2H3" Storyboard.TargetProperty="Opacity" From="0.05" To="0.36" Duration="0:0:0.62" BeginTime="0:0:0.34"/>
      <DoubleAnimation Storyboard.TargetName="T2B4" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.56" BeginTime="0:0:0.44"/>
      <DoubleAnimation Storyboard.TargetName="T2H4" Storyboard.TargetProperty="Opacity" From="0.05" To="0.34" Duration="0:0:0.56" BeginTime="0:0:0.44"/>
      <DoubleAnimation Storyboard.TargetName="T2B5" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.72" BeginTime="0:0:0.28"/>
      <DoubleAnimation Storyboard.TargetName="T2H5" Storyboard.TargetProperty="Opacity" From="0.05" To="0.34" Duration="0:0:0.72" BeginTime="0:0:0.28"/>
      <DoubleAnimation Storyboard.TargetName="T2B6" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.60" BeginTime="0:0:0.54"/>
      <DoubleAnimation Storyboard.TargetName="T2H6" Storyboard.TargetProperty="Opacity" From="0.05" To="0.34" Duration="0:0:0.60" BeginTime="0:0:0.54"/>
      <DoubleAnimation Storyboard.TargetName="T2B7" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.70" BeginTime="0:0:0.40"/>
      <DoubleAnimation Storyboard.TargetName="T2H7" Storyboard.TargetProperty="Opacity" From="0.05" To="0.32" Duration="0:0:0.70" BeginTime="0:0:0.40"/>
      <DoubleAnimation Storyboard.TargetName="T2B8" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.56" BeginTime="0:0:0.62"/>
      <DoubleAnimation Storyboard.TargetName="T2H8" Storyboard.TargetProperty="Opacity" From="0.05" To="0.32" Duration="0:0:0.56" BeginTime="0:0:0.62"/>

      <!-- T3 -->
      <DoubleAnimation Storyboard.TargetName="T3B1" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.66" BeginTime="0:0:0.26"/>
      <DoubleAnimation Storyboard.TargetName="T3H1" Storyboard.TargetProperty="Opacity" From="0.05" To="0.36" Duration="0:0:0.66" BeginTime="0:0:0.26"/>
      <DoubleAnimation Storyboard.TargetName="T3B2" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.56" BeginTime="0:0:0.38"/>
      <DoubleAnimation Storyboard.TargetName="T3H2" Storyboard.TargetProperty="Opacity" From="0.05" To="0.34" Duration="0:0:0.56" BeginTime="0:0:0.38"/>
      <DoubleAnimation Storyboard.TargetName="T3B3" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.74" BeginTime="0:0:0.18"/>
      <DoubleAnimation Storyboard.TargetName="T3H3" Storyboard.TargetProperty="Opacity" From="0.05" To="0.34" Duration="0:0:0.74" BeginTime="0:0:0.18"/>
      <DoubleAnimation Storyboard.TargetName="T3B4" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.60" BeginTime="0:0:0.50"/>
      <DoubleAnimation Storyboard.TargetName="T3H4" Storyboard.TargetProperty="Opacity" From="0.05" To="0.32" Duration="0:0:0.60" BeginTime="0:0:0.50"/>
      <DoubleAnimation Storyboard.TargetName="T3B5" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.62" BeginTime="0:0:0.62"/>
      <DoubleAnimation Storyboard.TargetName="T3H5" Storyboard.TargetProperty="Opacity" From="0.05" To="0.32" Duration="0:0:0.62" BeginTime="0:0:0.62"/>
      <DoubleAnimation Storyboard.TargetName="T3B6" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.70" BeginTime="0:0:0.34"/>
      <DoubleAnimation Storyboard.TargetName="T3H6" Storyboard.TargetProperty="Opacity" From="0.05" To="0.32" Duration="0:0:0.70" BeginTime="0:0:0.34"/>
      <DoubleAnimation Storyboard.TargetName="T3B7" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.58" BeginTime="0:0:0.54"/>
      <DoubleAnimation Storyboard.TargetName="T3H7" Storyboard.TargetProperty="Opacity" From="0.05" To="0.30" Duration="0:0:0.58" BeginTime="0:0:0.54"/>
      <DoubleAnimation Storyboard.TargetName="T3B8" Storyboard.TargetProperty="Opacity" From="0.35" To="1.0" Duration="0:0:0.60" BeginTime="0:0:0.46"/>
      <DoubleAnimation Storyboard.TargetName="T3H8" Storyboard.TargetProperty="Opacity" From="0.05" To="0.30" Duration="0:0:0.60" BeginTime="0:0:0.46"/>
    </Storyboard>
  </Window.Resources>

  <Canvas Width="380" Height="310" Background="Transparent">
    <Canvas x:Name="SnowCanvas" Width="235" Height="230" Canvas.Left="135" Canvas.Top="60" IsHitTestVisible="False" Background="Transparent"/>

    <Ellipse x:Name="Glow1" Width="170" Height="150" Opacity="0.10" Fill="#14FFD700" Canvas.Left="205" Canvas.Top="150"><Ellipse.Effect><BlurEffect Radius="18"/></Ellipse.Effect></Ellipse>
    <Ellipse x:Name="Glow2" Width="140" Height="125" Opacity="0.10" Fill="#12FFD700" Canvas.Left="145" Canvas.Top="178"><Ellipse.Effect><BlurEffect Radius="18"/></Ellipse.Effect></Ellipse>
    <Ellipse x:Name="Glow3" Width="125" Height="110" Opacity="0.10" Fill="#10FFD700" Canvas.Left="270" Canvas.Top="200"><Ellipse.Effect><BlurEffect Radius="18"/></Ellipse.Effect></Ellipse>

    <Path Data="M120,300 C160,278 205,282 240,292 C270,302 320,304 365,290 L365,310 L120,310 Z" Opacity="0.78">
      <Path.Fill>
        <LinearGradientBrush StartPoint="0,0" EndPoint="0,1">
          <GradientStop Color="#FFFFFF" Offset="0"/>
          <GradientStop Color="#EAF4FF" Offset="0.55"/>
          <GradientStop Color="#D3E6FF" Offset="1"/>
        </LinearGradientBrush>
      </Path.Fill>
      <Path.Effect><DropShadowEffect BlurRadius="12" ShadowDepth="0" Opacity="0.25"/></Path.Effect>
    </Path>

    <Viewbox Width="132" Height="190" Stretch="Fill" Canvas.Left="210" Canvas.Top="108">
      $t1
    </Viewbox>
    <Viewbox Width="108" Height="155" Stretch="Fill" Canvas.Left="142" Canvas.Top="148">
      $t2
    </Viewbox>
    <Viewbox Width="92" Height="132" Stretch="Fill" Canvas.Left="282" Canvas.Top="170">
      $t3
    </Viewbox>
  </Canvas>
</Window>
"@

  $reader = New-Object System.Xml.XmlNodeReader ([xml]$xaml)
  $win = [Windows.Markup.XamlReader]::Load($reader)

  $win.Add_SourceInitialized({
    param($sender, $e)
    $hwnd = [System.Windows.Interop.WindowInteropHelper]::new($sender).Handle
    if ($hwnd -ne [IntPtr]::Zero) {
      $ex = [Win32]::GetWindowLong($hwnd,[Win32]::GWL_EXSTYLE)
      [Win32]::SetWindowLong($hwnd,[Win32]::GWL_EXSTYLE,
        $ex -bor [Win32]::WS_EX_TRANSPARENT -bor [Win32]::WS_EX_LAYERED -bor [Win32]::WS_EX_TOOLWINDOW
      ) | Out-Null
    }
  })

  $wa = [System.Windows.SystemParameters]::WorkArea
  $win.Left = $wa.Right - $win.Width - 12
  $win.Top  = $wa.Bottom - $win.Height - 8

  $snowCanvas = $win.FindName("SnowCanvas")
  $rnd = New-Object System.Random
  $timer = New-Object System.Windows.Threading.DispatcherTimer
  $timer.Interval = [TimeSpan]::FromMilliseconds(33)

  $state = [pscustomobject]@{
    Canvas = $snowCanvas
    Rnd = $rnd
    Flakes = New-Object System.Collections.Generic.List[object]
    W = [double]$snowCanvas.Width
    H = [double]$snowCanvas.Height
  }
  $timer.Tag = $state
  $win.Tag = $timer

  $timer.add_Tick({
    param($sender, $e)
    $st = $sender.Tag
    foreach ($f in $st.Flakes) {
      $f.Y += $f.Speed
      $f.X += ($f.Drift + ([Math]::Sin(($f.Y/20.0) + $f.Phase) * 0.18))
      if ($f.Y -gt $st.H + 12) { $f.Y = -12; $f.X = $st.Rnd.NextDouble() * $st.W }
      if ($f.X -lt -12) { $f.X = $st.W + 12 }
      if ($f.X -gt $st.W + 12) { $f.X = -12 }
      [System.Windows.Controls.Canvas]::SetLeft($f.UI, $f.X)
      [System.Windows.Controls.Canvas]::SetTop($f.UI, $f.Y)
    }
  })

  $win.Add_Loaded({
    param($sender, $e)
    ($sender.FindResource("Ambient")).Begin($sender)
    ($sender.FindResource("Bulbs")).Begin($sender)

    $timerLocal = $sender.Tag
    $st = $timerLocal.Tag
    $st.Flakes.Clear()
    $st.Canvas.Children.Clear()

    function Add-Flake($sizeMin,$sizeMax,$speedMin,$speedMax,$opacityMin,$opacityMax,$blurMin,$blurMax) {
      $size  = $st.Rnd.NextDouble() * ($sizeMax-$sizeMin) + $sizeMin
      $x     = $st.Rnd.NextDouble() * $st.W
      $y     = $st.Rnd.NextDouble() * $st.H
      $speed = $st.Rnd.NextDouble() * ($speedMax-$speedMin) + $speedMin
      $drift = ($st.Rnd.NextDouble() * 0.9) - 0.45
      $phase = $st.Rnd.NextDouble() * 6.28

      $el = New-Object System.Windows.Shapes.Ellipse
      $el.Width = $size; $el.Height = $size
      $el.Fill = [System.Windows.Media.Brushes]::White
      $el.Opacity = ($st.Rnd.NextDouble() * ($opacityMax-$opacityMin) + $opacityMin)
      $el.IsHitTestVisible = $false

      $blur = $st.Rnd.NextDouble() * ($blurMax-$blurMin) + $blurMin
      if ($blur -gt 0.01) {
        $el.Effect = New-Object System.Windows.Media.Effects.BlurEffect
        $el.Effect.Radius = $blur
      }

      [System.Windows.Controls.Canvas]::SetLeft($el, $x)
      [System.Windows.Controls.Canvas]::SetTop($el, $y)
      $st.Canvas.Children.Add($el) | Out-Null
      $st.Flakes.Add([pscustomobject]@{ UI=$el; X=$x; Y=$y; Speed=$speed; Drift=$drift; Phase=$phase }) | Out-Null
    }

    for ($i=0; $i -lt 55; $i++) { Add-Flake 1.2 2.4 0.7 1.4 0.12 0.35 0.2 0.8 }
    for ($i=0; $i -lt 28; $i++) { Add-Flake 2.2 4.2 1.2 2.3 0.18 0.55 0.6 1.8 }

    $timerLocal.Start()
  })

  $win.Add_IsVisibleChanged({
    param($sender, $e)
    $timerLocal = $sender.Tag
    if ($sender.IsVisible) { $timerLocal.Start() } else { $timerLocal.Stop() }
  })

  return $win
}

$global:treeWin = $null
$global:hotkeyHostHwnd = [IntPtr]::Zero

function Toggle-Tree {
  if (-not $global:treeWin) {
    $global:treeWin = New-XmasTreeWindow
    $null = $global:treeWin.Show()
    return
  }
  if ($global:treeWin.IsVisible) { $global:treeWin.Hide() }
  else {
    $wa = [System.Windows.SystemParameters]::WorkArea
    $global:treeWin.Left = $wa.Right - $global:treeWin.Width - 12
    $global:treeWin.Top  = $wa.Bottom - $global:treeWin.Height - 8
    $global:treeWin.Show()
    $global:treeWin.Activate() | Out-Null
  }
}

$hotkeyHost = New-Object System.Windows.Window
$hotkeyHost.WindowStyle = 'None'
$hotkeyHost.AllowsTransparency = $true
$hotkeyHost.Background = 'Transparent'
$hotkeyHost.Width = 1; $hotkeyHost.Height = 1
$hotkeyHost.ShowInTaskbar = $false
$hotkeyHost.Topmost = $true
$hotkeyHost.Left = -10000; $hotkeyHost.Top = -10000
$hotkeyHost.Opacity = 0.0

$hotkeyHost.Add_SourceInitialized({
  param($sender, $e)
  $global:hotkeyHostHwnd = [System.Windows.Interop.WindowInteropHelper]::new($sender).Handle
  $src = [System.Windows.Interop.HwndSource]::FromHwnd($global:hotkeyHostHwnd)

  $null = $src.AddHook({
    param($hwnd, $msg, $wParam, $lParam, [ref]$handled)
    if ($msg -eq [Win32]::WM_HOTKEY -and $wParam.ToInt32() -eq $HOTKEY_ID) {
      Toggle-Tree
      $handled.Value = $true
    }
    return [IntPtr]::Zero
  })

  [Win32]::RegisterHotKey(
    $global:hotkeyHostHwnd, $HOTKEY_ID,
    ([Win32]::MOD_CONTROL -bor [Win32]::MOD_ALT),
    $VK_T
  ) | Out-Null
})

$hotkeyHost.Add_Closed({
  param($sender, $e)
  if ($global:hotkeyHostHwnd -ne [IntPtr]::Zero) {
    [Win32]::UnregisterHotKey($global:hotkeyHostHwnd, $HOTKEY_ID) | Out-Null
  }
  if ($global:treeWin) { $global:treeWin.Close() }
})

$null = $hotkeyHost.Show()
$app = New-Object System.Windows.Application
$null = $app.Run()
