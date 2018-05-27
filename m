From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MySQL 5.7.20 fails to install under macOS Sierra 10.12.6
Date: Sun, 27 May 2018 11:59:36 +0000
Message-ID: <36570.c392325887@nixpkgs.nixlore.dev>
In-Reply-To: <36570@nixpkgs.nixlore.dev>
References: <36570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36570#issuecomment-392325887
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That worked. I usually do:

```shell
$ nix-channel --update nixpkgs
$ nix-channel --update nixpkgs-unstable
```

I thought that was enough to be up-to-date.

Anyway, it's all working! Thanks for nailing down this one!
