From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 2.4.6 -> 2.4.7
Date: Mon, 28 May 2018 16:16:08 +0000
Message-ID: <41175.c392564102@nixpkgs.nixlore.dev>
In-Reply-To: <41175@nixpkgs.nixlore.dev>
References: <41175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41175#issuecomment-392564102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41175&attempt_id=01e6b843-abba-495b-99d7-d5decad206af)

Attempted: wireshark-cli

The following builds were skipped because they don't evaluate on x86_64-darwin: wireshark-gtk

Partial log (click to expand)
```
/nix/store/j4j7bshr3a0s72231rbzypahivd924ym-wireshark-cli-2.4.7/lib/libwsutil.8.0.0.dylib: fixing dylib
/nix/store/j4j7bshr3a0s72231rbzypahivd924ym-wireshark-cli-2.4.7/lib/libwireshark.10.1.7.dylib: fixing dylib
/nix/store/j4j7bshr3a0s72231rbzypahivd924ym-wireshark-cli-2.4.7/lib/libwiretap.7.0.7.dylib: fixing dylib
/nix/store/j4j7bshr3a0s72231rbzypahivd924ym-wireshark-cli-2.4.7/lib/libwscodecs.1.1.0.dylib: fixing dylib
/nix/store/j4j7bshr3a0s72231rbzypahivd924ym-wireshark-cli-2.4.7/lib/libwsutil.8.0.0.dylib: fixing dylib
/nix/store/j4j7bshr3a0s72231rbzypahivd924ym-wireshark-cli-2.4.7/lib/libwireshark.10.1.7.dylib: fixing dylib
/nix/store/j4j7bshr3a0s72231rbzypahivd924ym-wireshark-cli-2.4.7/lib/libwiretap.7.0.7.dylib: fixing dylib
/nix/store/j4j7bshr3a0s72231rbzypahivd924ym-wireshark-cli-2.4.7/lib/libwscodecs.1.1.0.dylib: fixing dylib
/nix/store/j4j7bshr3a0s72231rbzypahivd924ym-wireshark-cli-2.4.7/lib/libwsutil.8.0.0.dylib: fixing dylib
/nix/store/j4j7bshr3a0s72231rbzypahivd924ym-wireshark-cli-2.4.7
```
