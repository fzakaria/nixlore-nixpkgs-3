From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Wed, 14 Mar 2018 10:21:09 +0000
Message-ID: <35557.c372971852@nixpkgs.nixlore.dev>
In-Reply-To: <35557@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#issuecomment-372971852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35557&attempt_id=afafef65-6e60-4268-a19b-b354bb99bfb7)

Attempted: flexget

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/madmn023jfdhml8wrcbxs915224yi5wf-FlexGet-2.13.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/madmn023jfdhml8wrcbxs915224yi5wf-FlexGet-2.13.0/lib  /nix/store/madmn023jfdhml8wrcbxs915224yi5wf-FlexGet-2.13.0/bin
patching script interpreter paths in /nix/store/madmn023jfdhml8wrcbxs915224yi5wf-FlexGet-2.13.0
checking for references to /build in /nix/store/madmn023jfdhml8wrcbxs915224yi5wf-FlexGet-2.13.0...
wrapping `/nix/store/madmn023jfdhml8wrcbxs915224yi5wf-FlexGet-2.13.0/bin/flexget-headless'...
wrapping `/nix/store/madmn023jfdhml8wrcbxs915224yi5wf-FlexGet-2.13.0/bin/flexget'...
/nix/store/madmn023jfdhml8wrcbxs915224yi5wf-FlexGet-2.13.0
```
