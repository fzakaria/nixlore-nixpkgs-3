From: "matthias-t" <matthias-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-wayland: warnings, quirks
Date: Mon, 05 Aug 2019 17:31:31 +0000
Message-ID: <66093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66093
X-GitHub-Login: matthias-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

-   ```
    (firefox): GLib-GObject-WARNING **: invalid cast from 'GdkWaylandDisplay' to 'GdkX11Display'
    ```


- the font is weird. it's definitely not my default font

-   one of the cursor icons isn't working, the one when you hover a link
    ```
    Gdk-Message: Unable to load hand2 from the cursor theme
    ```

### Steps to reproduce

Use `firefox-wayland` on `sway`


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.5, NixOS, 19.09.git (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173238.4b6dd53b90a"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66093
