From: "mbucc" <mbucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot build inkscape on osx
Date: Sat, 04 Jun 2016 16:40:21 +0000
Message-ID: <15768.c223765363@nixpkgs.nixlore.dev>
In-Reply-To: <15768@nixpkgs.nixlore.dev>
References: <15768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15768#issuecomment-223765363
X-GitHub-Login: mbucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin so this is fixed?  (I am new to nix and still learning.)

I tried:

```
$ nix-channel --update
...
$ nix-env -u
...
$ nix-env -i inkscape
...
```

and still get the same error.
