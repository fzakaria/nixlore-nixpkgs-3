From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lolcat: 99.9.69 -> 99.9.99
Date: Sun, 21 Jul 2019 16:55:31 +0000
Message-ID: <65218.c513570210@nixpkgs.nixlore.dev>
In-Reply-To: <65218@nixpkgs.nixlore.dev>
References: <65218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65218#issuecomment-513570210
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used
```
$ nix-shell -p bundler --run 'bundle lock --update'
$ nix-shell -p bundix --run 'bundix'
```
The versions of the dependencies didn't change
