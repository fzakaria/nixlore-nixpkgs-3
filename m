From: "gaurav-src" <gaurav-src@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brave and Chromium unresponsive : possibly graphical issue
Date: Tue, 02 Jun 2020 22:00:48 +0000
Message-ID: <63968.c637829122@nixpkgs.nixlore.dev>
In-Reply-To: <63968@nixpkgs.nixlore.dev>
References: <63968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63968#issuecomment-637829122
X-GitHub-Login: gaurav-src
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having the same issue on Void Linux. Brave just stops responding. It works fine until `Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf` pops up on terminal.
```
[3203:3203:0603/031850.734667:ERROR:gl_surface_glx.cc(90)] glXGetFBConfigs failed.
[3203:3203:0603/031850.734827:ERROR:gl_surface_glx.cc(130)] Failed to get GLXConfig
[3203:3203:0603/031850.734868:ERROR:gl_surface_glx.cc(479)] CreateDummyWindow(gfx::GetXDisplay()) failed
[3203:3203:0603/031850.734907:ERROR:gl_initializer_x11.cc(148)] GLSurfaceGLX::InitializeOneOff failed.
[3203:3203:0603/031850.740884:ERROR:viz_main_impl.cc(159)] Exiting GPU process due to errors during initialization
MESA-LOADER: failed to retrieve device information
MESA-LOADER: failed to open amdgpu (search paths /run/opengl-driver/lib/dri)
failed to load driver: amdgpu
MESA-LOADER: failed to open kms_swrast (search paths /run/opengl-driver/lib/dri)
failed to load driver: kms_swrast
MESA-LOADER: failed to open swrast (search paths /run/opengl-driver/lib/dri)
failed to load swrast driver
[3178:3178:0603/031850.942100:ERROR:browser_switcher_service.cc(238)] XXX Init()
[3178:3178:0603/031852.914456:ERROR:CONSOLE(0)] "Unchecked runtime.lastError: Cannot access contents of url "chrome://newtab/". Extension manifest must request permission to access this host.", source: chrome-extension://mnojpmjdmbbfmejpflffifhffcmidifd/_generated_background_page.html (0)
Fontconfig warning: "/etc/fonts/fonts.conf", line 5: unknown element "its:rules"
Fontconfig warning: "/etc/fonts/fonts.conf", line 6: unknown element "its:translateRule"
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'translate'
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'selector'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'xmlns:its'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'version'
Fontconfig warning: "/etc/fonts/fonts.conf", line 9: unknown element "description"
Fontconfig warning: "/home/vitkrn/.config/fontconfig/fonts.conf", line 4: unknown element "its:rules"
Fontconfig warning: "/home/vitkrn/.config/fontconfig/fonts.conf", line 5: unknown element "its:translateRule"
Fontconfig error: "/home/vitkrn/.config/fontconfig/fonts.conf", line 5: invalid attribute 'selector'
Fontconfig error: "/home/vitkrn/.config/fontconfig/fonts.conf", line 5: invalid attribute 'translate'
Fontconfig error: "/home/vitkrn/.config/fontconfig/fonts.conf", line 6: invalid attribute 'version'
Fontconfig error: "/home/vitkrn/.config/fontconfig/fonts.conf", line 6: invalid attribute 'xmlns:its'
Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf
```
