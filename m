From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gssdp: 1.0.1 -> 1.0.2
Date: Fri, 09 Mar 2018 00:44:26 +0000
Message-ID: <36587.c371675213@nixpkgs.nixlore.dev>
In-Reply-To: <36587@nixpkgs.nixlore.dev>
References: <36587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36587#issuecomment-371675213
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36587&attempt_id=9fefaeba-79fb-4bec-ac29-d93444a12970)

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-gssdp-1.0.2.drv-0/gssdp-1.0.2'
make[1]: Leaving directory '/private/tmp/nix-build-gssdp-1.0.2.drv-0/gssdp-1.0.2'
glibPreFixupPhase
post-installation fixup
Removing /nix/store/fhhng4kqrd2f6mf8n1mpgcd0p01w5jdf-gssdp-1.0.2/share/gtk-doc
rmdir: failed to remove '/nix/store/fhhng4kqrd2f6mf8n1mpgcd0p01w5jdf-gssdp-1.0.2/share': Directory not empty
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fhhng4kqrd2f6mf8n1mpgcd0p01w5jdf-gssdp-1.0.2/lib
patching script interpreter paths in /nix/store/fhhng4kqrd2f6mf8n1mpgcd0p01w5jdf-gssdp-1.0.2
/nix/store/fhhng4kqrd2f6mf8n1mpgcd0p01w5jdf-gssdp-1.0.2
```
