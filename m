From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drop old ghc versions 7.10.3, 8.0.2, and 8.4.3.
Date: Fri, 02 Nov 2018 19:34:05 +0000
Message-ID: <49653.c435485669@nixpkgs.nixlore.dev>
In-Reply-To: <49653@nixpkgs.nixlore.dev>
References: <49653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49653#issuecomment-435485669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49653&attempt_id=3304b623-ee4f-4e88-a5b6-1c65ba46b738)

Attempted: zsh-git-prompt

Partial log (click to expand)
```
Registering library for git-prompt-0.1.0.0..
post-installation fixup
Moving /nix/store/wqicszpx76y8c756m9sf0g9m5sap49zw-zsh-git-prompt-0.5/share/doc to /nix/store/vqi4l71iwj6r2f3aq48ryizr51pj095l-zsh-git-prompt-0.5-doc/share/doc
rmdir: failed to remove '/nix/store/wqicszpx76y8c756m9sf0g9m5sap49zw-zsh-git-prompt-0.5/share': Directory not empty
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wqicszpx76y8c756m9sf0g9m5sap49zw-zsh-git-prompt-0.5/lib
patching script interpreter paths in /nix/store/wqicszpx76y8c756m9sf0g9m5sap49zw-zsh-git-prompt-0.5
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/vqi4l71iwj6r2f3aq48ryizr51pj095l-zsh-git-prompt-0.5-doc
/nix/store/wqicszpx76y8c756m9sf0g9m5sap49zw-zsh-git-prompt-0.5
```
