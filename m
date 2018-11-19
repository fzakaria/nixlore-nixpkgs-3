From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inter-ui: 2.5 -> 3.0
Date: Mon, 19 Nov 2018 20:48:35 +0000
Message-ID: <50782.c440036633@nixpkgs.nixlore.dev>
In-Reply-To: <50782@nixpkgs.nixlore.dev>
References: <50782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50782#issuecomment-440036633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50782&attempt_id=edc852f2-8427-4100-9f97-a05b923444f4)

Attempted: inter-ui

Partial log (click to expand)
```
  inflating: /nix/store/28nzjfggskmm0nzyapdmni5z4x31a4gp-inter-ui-3.0/share/fonts/opentype/Inter-UI-Bold.otf
  inflating: /nix/store/28nzjfggskmm0nzyapdmni5z4x31a4gp-inter-ui-3.0/share/fonts/opentype/Inter-UI-Medium.otf
  inflating: /nix/store/28nzjfggskmm0nzyapdmni5z4x31a4gp-inter-ui-3.0/share/fonts/opentype/Inter-UI-MediumItalic.otf
  inflating: /nix/store/28nzjfggskmm0nzyapdmni5z4x31a4gp-inter-ui-3.0/share/fonts/opentype/Inter-UI-Black.otf
  inflating: /nix/store/28nzjfggskmm0nzyapdmni5z4x31a4gp-inter-ui-3.0/share/fonts/opentype/Inter-UI-Italic.otf
  inflating: /nix/store/28nzjfggskmm0nzyapdmni5z4x31a4gp-inter-ui-3.0/share/fonts/opentype/Inter-UI-SemiBold.otf
  inflating: /nix/store/28nzjfggskmm0nzyapdmni5z4x31a4gp-inter-ui-3.0/share/fonts/opentype/Inter-UI-ExtraBoldItalic.otf
  inflating: /nix/store/28nzjfggskmm0nzyapdmni5z4x31a4gp-inter-ui-3.0/share/fonts/opentype/Inter-UI-SemiBoldItalic.otf
fixed-output derivation produced path '/nix/store/11z31ix6wkg7mlixcnhh0mrjf1jryx57-inter-ui-3.0' with sha256 hash '16qmb8farkh41i56f0vvbxcg32rbg7my64amwz5y8gyy73i3320q' instead of the expected hash '02mscwjh3iwd2nl5vah3qcncwkl4jpmi2xxngyf0bhcsmrixi1c6'
error: build of '/nix/store/p36rc3abrsr6q9ypzkglz5b6j63n0zvc-inter-ui-3.0.drv' failed
```
