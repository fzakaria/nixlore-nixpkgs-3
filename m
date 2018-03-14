From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Wed, 14 Mar 2018 10:07:47 +0000
Message-ID: <35557.c372968069@nixpkgs.nixlore.dev>
In-Reply-To: <35557@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#issuecomment-372968069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35557&attempt_id=71d9aa9e-8521-4d3b-9693-3ca9560c3a70)

Attempted: flexget

Partial log (click to expand)
```
/tmp/nix-build-FlexGet-2.13.0.drv-0/FlexGet-2.13.0
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/madmn023jfdhml8wrcbxs915224yi5wf-FlexGet-2.13.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/madmn023jfdhml8wrcbxs915224yi5wf-FlexGet-2.13.0/lib  /nix/store/madmn023jfdhml8wrcbxs915224yi5wf-FlexGet-2.13.0/bin 
patching script interpreter paths in /nix/store/madmn023jfdhml8wrcbxs915224yi5wf-FlexGet-2.13.0
checking for references to /tmp/nix-build-FlexGet-2.13.0.drv-0 in /nix/store/madmn023jfdhml8wrcbxs915224yi5wf-FlexGet-2.13.0...
wrapping `/nix/store/madmn023jfdhml8wrcbxs915224yi5wf-FlexGet-2.13.0/bin/flexget'...
wrapping `/nix/store/madmn023jfdhml8wrcbxs915224yi5wf-FlexGet-2.13.0/bin/flexget-headless'...
```
