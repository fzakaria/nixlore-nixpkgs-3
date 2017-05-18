From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox GUI crashes
Date: Thu, 18 May 2017 11:53:44 +0000
Message-ID: <25890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25890
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Virtual Box GUI crashes when trying to use it

### Steps to reproduce

1. Start VirtualBox GUI.
2. Select (for example) "Machine > Add"
3. VirtualBox GUI is crashed

When starting the GUI from a Terminal, I get this output:

```

** (VirtualBox:20864): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
Qt WARNING: libpng warning: iCCP: known incorrect sRGB profile

(VirtualBox:20864): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
Trace/breakpoint trap

```

## Technical details

* System: 17.09pre107265.0afb6d789c (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: "17.09pre107265.0afb6d789c"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25890
