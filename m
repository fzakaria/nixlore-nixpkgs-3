From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udiskie: 1.7.1 -> 1.7.2
Date: Mon, 23 Oct 2017 21:57:07 +0000
Message-ID: <30526.c338808849@nixpkgs.nixlore.dev>
In-Reply-To: <30526@nixpkgs.nixlore.dev>
References: <30526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30526#issuecomment-338808849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
gzipping man pages under /nix/store/idsn6sb9lmkfq8xnnmm9gc0cq359imcb-udiskie-1.7.2/share/man/
stripping (with flags -S) in /nix/store/idsn6sb9lmkfq8xnnmm9gc0cq359imcb-udiskie-1.7.2/lib  /nix/store/idsn6sb9lmkfq8xnnmm9gc0cq359imcb-udiskie-1.7.2/bin 
patching script interpreter paths in /nix/store/idsn6sb9lmkfq8xnnmm9gc0cq359imcb-udiskie-1.7.2
checking for references to /tmp/nix-build-udiskie-1.7.2.drv-0 in /nix/store/idsn6sb9lmkfq8xnnmm9gc0cq359imcb-udiskie-1.7.2...
wrapping `/nix/store/idsn6sb9lmkfq8xnnmm9gc0cq359imcb-udiskie-1.7.2/bin/.udiskie-info-wrapped'...
wrapping `/nix/store/idsn6sb9lmkfq8xnnmm9gc0cq359imcb-udiskie-1.7.2/bin/.udiskie-umount-wrapped'...
wrapping `/nix/store/idsn6sb9lmkfq8xnnmm9gc0cq359imcb-udiskie-1.7.2/bin/.udiskie-mount-wrapped'...
wrapping `/nix/store/idsn6sb9lmkfq8xnnmm9gc0cq359imcb-udiskie-1.7.2/bin/.udiskie-wrapped'...
/nix/store/idsn6sb9lmkfq8xnnmm9gc0cq359imcb-udiskie-1.7.2

```
