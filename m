From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tkinter: fix darwin build
Date: Fri, 16 Mar 2018 20:29:38 +0000
Message-ID: <37141.c373835965@nixpkgs.nixlore.dev>
In-Reply-To: <37141@nixpkgs.nixlore.dev>
References: <37141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37141#issuecomment-373835965
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37141&attempt_id=8cd38239-67c3-4aaf-a380-66839d429897)

Attempted: profanity

The following builds were skipped because they don't evaluate on aarch64-linux: stabber

Partial log (click to expand)
```
these paths will be fetched (0.34 MiB download, 1.76 MiB unpacked):
  /nix/store/8dndjh87a6193aa05p1vqx0xl6w5qrxr-libmesode-0.9.1
  /nix/store/ijp17f5wq7kkxv64isi1cicxq607px83-profanity-0.5.1
  /nix/store/n1d0hvf7azc35zigv6m32if74i3z0n7l-libotr-4.1.1
copying path '/nix/store/8dndjh87a6193aa05p1vqx0xl6w5qrxr-libmesode-0.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/n1d0hvf7azc35zigv6m32if74i3z0n7l-libotr-4.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ijp17f5wq7kkxv64isi1cicxq607px83-profanity-0.5.1' from 'https://cache.nixos.org'...
/nix/store/ijp17f5wq7kkxv64isi1cicxq607px83-profanity-0.5.1
```
