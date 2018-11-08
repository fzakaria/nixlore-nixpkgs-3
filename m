From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add licenses
Date: Thu, 08 Nov 2018 20:40:41 +0000
Message-ID: <49937.c437147920@nixpkgs.nixlore.dev>
In-Reply-To: <49937@nixpkgs.nixlore.dev>
References: <49937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49937#issuecomment-437147920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49937&attempt_id=ea673d3a-6444-41fd-9e62-9c96779a3eb7)

Attempted: cwebbin, peg, tie, tradcpp, xcbuild

The following builds were skipped because they don't evaluate on x86_64-darwin: eggdbus, ltrace, parse-cli-bin

Partial log (click to expand)
```
b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/czc2r8z773qndrkd40sz9pjpdmn1h5ks-cwebbin-22p
/nix/store/4575c28fq56dxdc25pz2nhi9j54yicif-peg-0.1.18
/nix/store/bagwcrf3srqci1lxq88119m7hyggl10j-tie-2.4
/nix/store/plmkz6vvmrzhpcsnlmfkay20s1cn1ycv-tradcpp-0.5.2
/nix/store/g2fvrj3dhjk82nmadgch4ixrj8png17j-xcodebuild-0.1.2-pre
```
