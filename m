From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamspeak_client is broken in master
Date: Tue, 19 Jun 2018 19:11:28 +0000
Message-ID: <36793.c398512110@nixpkgs.nixlore.dev>
In-Reply-To: <36793@nixpkgs.nixlore.dev>
References: <36793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36793#issuecomment-398512110
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a temporary work-around, installing the 17.09 release should work (it did on my 18.03 system):
```
nix-env -f https://github.com/NixOS/nixpkgs/archive/17.09.tar.gz -Ai teamspeak_client
```
