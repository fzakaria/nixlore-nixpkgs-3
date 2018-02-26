From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: Clean up platform conditionals
Date: Mon, 26 Feb 2018 16:29:14 +0000
Message-ID: <35450.c368561060@nixpkgs.nixlore.dev>
In-Reply-To: <35450@nixpkgs.nixlore.dev>
References: <35450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35450#issuecomment-368561060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35450&attempt_id=45ea3a98-b968-4e7b-aac9-d0a68ef3ca59)

Partial log (click to expand)
```
  inflating: ZuluJCEPolicies/DISCLAIMER
  inflating: ZuluJCEPolicies/local_policy.jar
  inflating: ZuluJCEPolicies/US_export_policy.jar
post-installation fixup
moving /nix/store/5qa4b4x1dckarlh7x3gsc938k3dchlab-zulu1.8.0_121-8.20.0.5/man to /nix/store/5qa4b4x1dckarlh7x3gsc938k3dchlab-zulu1.8.0_121-8.20.0.5/share/man
gzipping man pages under /nix/store/5qa4b4x1dckarlh7x3gsc938k3dchlab-zulu1.8.0_121-8.20.0.5/share/man/
strip is /nix/store/s9jx32z9rbvzqaaa4fyndfz0zjfvl646-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5qa4b4x1dckarlh7x3gsc938k3dchlab-zulu1.8.0_121-8.20.0.5/lib  /nix/store/5qa4b4x1dckarlh7x3gsc938k3dchlab-zulu1.8.0_121-8.20.0.5/bin
patching script interpreter paths in /nix/store/5qa4b4x1dckarlh7x3gsc938k3dchlab-zulu1.8.0_121-8.20.0.5
/nix/store/5qa4b4x1dckarlh7x3gsc938k3dchlab-zulu1.8.0_121-8.20.0.5
```
