From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Icons doens't showed in Eolie
Date: Sun, 15 Sep 2019 20:04:53 +0000
Message-ID: <68851.c531595021@nixpkgs.nixlore.dev>
In-Reply-To: <68851@nixpkgs.nixlore.dev>
References: <68851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68851#issuecomment-531595021
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works if i start it from KDE menu (or Krunner) :tada: 

But if i run it with Konsole, it still does not have icons :confused: 

```
eolie
**GLib-GIO-Message: 21:59:09.242: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
[INFO] 2019-09-15 21:59:09 PyFxA missing: pip3 install --user pyfxa
[INFO] 2019-09-15 21:59:09 Cyrpto missing: pip3 install --user pycrypto

(org.gnome.Eolie:8339): Gtk-WARNING **: 21:59:09.384: Could not find the icon 'go-previous-symbolic-ltr'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
        http://icon-theme.freedesktop.org/releases
Could not initialize PyGObjectGLib-GIO-Message: 21:59:10.016: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
[ERROR] 2019-09-15 21:59:10 DatabasePhishing::__save_rules():Expecting value: line 1 column 1 (char 0) -> b'You have exceeded the request rate limit for this method. Please see the response headers for usage stats. For more information about rate limiting on Phishtank, please see our developer site: http://www.phishtank.com/developer_info.php'**
```


Another bug (i don't know if i should open another issue), the parameters are lost at each new session :confused:
