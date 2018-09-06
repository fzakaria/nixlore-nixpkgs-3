From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nix 2.1 on 18.09
Date: Thu, 06 Sep 2018 19:33:57 +0000
Message-ID: <46192.c419215096@nixpkgs.nixlore.dev>
In-Reply-To: <46192@nixpkgs.nixlore.dev>
References: <46192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46192#issuecomment-419215096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46192&attempt_id=29055da9-bbf6-47d5-922c-4c7482061912)

Attempted: nix, nix-plugins

Partial log (click to expand)
```
[100%] Built target nix-extra-builtins
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/xmsyhapapax3czkcbqxynb8hcn5lf7n8-nix-plugins-5.0.0/lib/nix/plugins/libnix-extra-builtins.dylib
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xmsyhapapax3czkcbqxynb8hcn5lf7n8-nix-plugins-5.0.0/lib
patching script interpreter paths in /nix/store/xmsyhapapax3czkcbqxynb8hcn5lf7n8-nix-plugins-5.0.0
/nix/store/04a3khpnqisasd5pwwyqb3ck39ys2nxv-nix-2.1.1
/nix/store/xmsyhapapax3czkcbqxynb8hcn5lf7n8-nix-plugins-5.0.0
```
