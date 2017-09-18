From: "ktf" <ktf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p pandoc fails with circular dependency on Mac
Date: Mon, 18 Sep 2017 13:51:12 +0000
Message-ID: <29527.c330227849@nixpkgs.nixlore.dev>
In-Reply-To: <29527@nixpkgs.nixlore.dev>
References: <29527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29527#issuecomment-330227849
X-GitHub-Login: ktf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mmm... sorry:
```bash
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
18.03pre114739.d0d905668c
```
