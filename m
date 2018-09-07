From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update dead homepage links
Date: Fri, 07 Sep 2018 23:34:57 +0000
Message-ID: <46347.c419592626@nixpkgs.nixlore.dev>
In-Reply-To: <46347@nixpkgs.nixlore.dev>
References: <46347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46347#issuecomment-419592626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46347&attempt_id=648b081a-862e-4396-9b81-a155728f616c)

Attempted: x11_ssh_askpass

Partial log (click to expand)
```
ln -s x11-ssh-askpass.1 /nix/store/8wz0naw7nnf38h5945s4qcd0c6l6yw9p-x11-ssh-askpass-1.2.4.1-man/share/man/man1/ssh-askpass.1
install.man in . done
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gwwyijmhaw75gp4f2yb7fh0mr01imm7v-x11-ssh-askpass-1.2.4.1/libexec
patching script interpreter paths in /nix/store/gwwyijmhaw75gp4f2yb7fh0mr01imm7v-x11-ssh-askpass-1.2.4.1
gzipping man pages under /nix/store/8wz0naw7nnf38h5945s4qcd0c6l6yw9p-x11-ssh-askpass-1.2.4.1-man/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/8wz0naw7nnf38h5945s4qcd0c6l6yw9p-x11-ssh-askpass-1.2.4.1-man
/nix/store/gwwyijmhaw75gp4f2yb7fh0mr01imm7v-x11-ssh-askpass-1.2.4.1
```
