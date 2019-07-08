From: "ORESoftware" <ORESoftware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos minimal ISO is missing 'wget'
Date: Mon, 08 Jul 2019 19:09:04 +0000
Message-ID: <1489.c509353459@nixpkgs.nixlore.dev>
In-Reply-To: <1489@nixpkgs.nixlore.dev>
References: <1489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1489#issuecomment-509353459
X-GitHub-Login: ORESoftware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti how about wget?

```
$  nix-env -iA nixos.wget
```

install log:

```
installing 'wget-1.20.3'
these paths will be fetched (0.62 MiB download, 3.08 MiB unpacked):
  /nix/store/i5pxv29r9b00kqpiin7c9znz3w2r7693-wget-1.20.3
copying path '/nix/store/i5pxv29r9b00kqpiin7c9znz3w2r7693-wget-1.20.3' from 'https://cache.nixos.org'...
building '/nix/store/98w0qqa6cyk5x34lrhz6rhx2nkhppvm9-user-environment.drv'...
created 3158 symlinks in user environment
```
