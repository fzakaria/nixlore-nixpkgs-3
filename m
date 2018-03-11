From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlscan: 0.8.6 -> 0.8.7
Date: Sun, 11 Mar 2018 13:33:09 +0000
Message-ID: <36792.c372115915@nixpkgs.nixlore.dev>
In-Reply-To: <36792@nixpkgs.nixlore.dev>
References: <36792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36792#issuecomment-372115915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36792&attempt_id=1fb4023e-b44f-431e-adae-8f8c51b920fb)

Attempted: urlscan

Partial log (click to expand)
```
/tmp/nix-build-urlscan-0.8.7.drv-0/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fzjd8zhy7alawwdg0czwsy1wfaqvamsi-urlscan-0.8.7
gzipping man pages under /nix/store/fzjd8zhy7alawwdg0czwsy1wfaqvamsi-urlscan-0.8.7/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fzjd8zhy7alawwdg0czwsy1wfaqvamsi-urlscan-0.8.7/lib  /nix/store/fzjd8zhy7alawwdg0czwsy1wfaqvamsi-urlscan-0.8.7/bin 
patching script interpreter paths in /nix/store/fzjd8zhy7alawwdg0czwsy1wfaqvamsi-urlscan-0.8.7
checking for references to /tmp/nix-build-urlscan-0.8.7.drv-0 in /nix/store/fzjd8zhy7alawwdg0czwsy1wfaqvamsi-urlscan-0.8.7...
wrapping `/nix/store/fzjd8zhy7alawwdg0czwsy1wfaqvamsi-urlscan-0.8.7/bin/urlscan'...
/nix/store/fzjd8zhy7alawwdg0czwsy1wfaqvamsi-urlscan-0.8.7
```
