From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-im: available on the other Unix-like platforms
Date: Wed, 23 May 2018 15:47:42 +0000
Message-ID: <40986.c391397409@nixpkgs.nixlore.dev>
In-Reply-To: <40986@nixpkgs.nixlore.dev>
References: <40986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40986#issuecomment-391397409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40986&attempt_id=4757dcca-9358-4710-8572-5f9c9f94b39a)

Attempted: sc-im

Partial log (click to expand)
```
install doc /nix/store/kabf0r21m6wcasr5vca8j266ijisvwh2-sc-im-0.7.0/share/scim/scim_help
install plot_* /nix/store/kabf0r21m6wcasr5vca8j266ijisvwh2-sc-im-0.7.0/share/scim/
install -d /nix/store/kabf0r21m6wcasr5vca8j266ijisvwh2-sc-im-0.7.0/share/man/man1/
install -m 644 sc-im.1 /nix/store/kabf0r21m6wcasr5vca8j266ijisvwh2-sc-im-0.7.0/share/man/man1/scim.1
post-installation fixup
gzipping man pages under /nix/store/kabf0r21m6wcasr5vca8j266ijisvwh2-sc-im-0.7.0/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kabf0r21m6wcasr5vca8j266ijisvwh2-sc-im-0.7.0/bin
patching script interpreter paths in /nix/store/kabf0r21m6wcasr5vca8j266ijisvwh2-sc-im-0.7.0
/nix/store/kabf0r21m6wcasr5vca8j266ijisvwh2-sc-im-0.7.0
```
