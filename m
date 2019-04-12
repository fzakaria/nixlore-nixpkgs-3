From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] thunderbird: 60.5.1 -> 60.6.0
Date: Fri, 12 Apr 2019 12:46:13 +0000
Message-ID: <58352.c482560999@nixpkgs.nixlore.dev>
In-Reply-To: <58352@nixpkgs.nixlore.dev>
References: <58352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58352#issuecomment-482560999
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works.
```
git fetch --force upstream pull/58352/head:pull_58352
git checkout pull_58352
nix-build --keep-failed --keep-going -I nixpkgs=. -o thunderbird -A pkgs.thunderbird
./thunderbird/bin/thunderbird
```
