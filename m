From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternal-terminal: 5.1.10 -> 6.0.4
Date: Thu, 31 Oct 2019 19:44:05 +0000
Message-ID: <70419.c548538492@nixpkgs.nixlore.dev>
In-Reply-To: <70419@nixpkgs.nixlore.dev>
References: <70419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70419#issuecomment-548538492
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b, can you explain further? I don't know how ofBorg works!

FWIW, I just ran
```
NIX_PATH="nixpkgs=https://github.com/NixOS/nixpkgs/archive/4b2f7063f617bcc0eb50de19f660a4f9a50a1488.tar.gz" nix-shell -p eternal-terminal
```

on my Mac, and everything works as expected (connecting to a NixOS et server).
