From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating a wifi hotspot doesn't work
Date: Fri, 06 Sep 2019 22:47:57 +0000
Message-ID: <67956.c529038592@nixpkgs.nixlore.dev>
In-Reply-To: <67956@nixpkgs.nixlore.dev>
References: <67956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67956#issuecomment-529038592
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gregor-alexandru  Off the top of my head I don't recall a better way than
```
nix search linuxPackages_ 
```
or
```
nix repl '<nixpkgs>'
$ linuxPackages_ # tab completions
```
