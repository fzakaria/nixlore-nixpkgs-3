From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtpass: 1.2.3 -> 1.3.0
Date: Wed, 28 Aug 2019 23:49:58 +0000
Message-ID: <67660.r281159388@nixpkgs.nixlore.dev>
In-Reply-To: <67660@nixpkgs.nixlore.dev>
References: <67660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67660#pullrequestreview-281159388
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see to just get a segfault when running this.

```
[nix-shell:~/.cache/nix-review/pr-67660]$ ./results/qtpass/bin/qtpass
Segmentation fault
```
