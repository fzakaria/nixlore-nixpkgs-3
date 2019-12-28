From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 3.0.5 -> 3.2.0
Date: Sat, 28 Dec 2019 14:30:43 +0000
Message-ID: <76601.c569421897@nixpkgs.nixlore.dev>
In-Reply-To: <76601@nixpkgs.nixlore.dev>
References: <76601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76601#issuecomment-569421897
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and tested with with nix-review. Not sure if that's a trust issue but ofborg didn't build for darwin 
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/teto/.cache/nixpkgs-review/pr-76601/build.nix
[14 built, 40 copied (85.7 MiB), 33.3 MiB DL]
https://github.com/NixOS/nixpkgs/pull/76601
7 package built:
compactor haka ostinato termshark wifite2 wireshark wireshark-cli
```
