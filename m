From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Icons doens't showed in Eolie
Date: Sun, 15 Sep 2019 15:59:50 +0000
Message-ID: <68851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68851
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Eolie doesn't show icons

**To Reproduce**
Run Eolie
![image](https://user-images.githubusercontent.com/6325757/64924139-7611c400-d7e1-11e9-8745-79fc4d517b17.png)

**Expected behavior**
Eolie with icons like in [the website's screnshot ![](https://wiki.gnome.org/Apps/Eolie?action=AttachFile&do=get&target=screenshot.jpg)](https://wiki.gnome.org/Apps/Eolie)

**Additional context**
When i start Eolie from the console, i have this output

```
eolie
GLib-GIO-Message: 17:38:23.068: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
[INFO] 2019-09-15 17:38:23 PyFxA missing: pip3 install --user pyfxa
[INFO] 2019-09-15 17:38:23 Cyrpto missing: pip3 install --user pycrypto

(org.gnome.Eolie:18381): Gtk-WARNING **: 17:38:23.195: Could not find the icon 'go-previous-symbolic-ltr'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
        http://icon-theme.freedesktop.org/releases
Could not initialize PyGObjectGLib-GIO-Message: 17:38:23.686: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
[ERROR] 2019-09-15 17:38:28 DatabasePhishing::__save_rules():Expecting value: line 1 column 1 (char 0) -> b'You have exceeded the request rate limit for this method. Please see the response headers for usage stats. For more information about rate limiting on Phishtank, please see our developer site: http://www.phishtank.com/developer_info.php'
```

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.69, NixOS, 19.03.173453.0d79decdb3b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(pinage404): `"home-manager-19.03, nixos-19.03.173450.609fe21661d, nixos-unstable-19.09pre191617.4e60699fa72"`
 - channels(root): `"nixos-19.03.173495.7339bd47600"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

i don't know how to fill the previous fields but it should be there https://github.com/NixOS/nixpkgs/blob/4d4b67b65e831159430a036f64d323e3cc007701/pkgs/applications/networking/browsers/eolie/default.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68851
