From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqrencode: 3.4.4 -> 4.0.0
Date: Tue, 27 Feb 2018 10:08:13 +0000
Message-ID: <35800.c368817604@nixpkgs.nixlore.dev>
In-Reply-To: <35800@nixpkgs.nixlore.dev>
References: <35800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35800#issuecomment-368817604
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adolfogc Most hashes in nixpkgs are in base32. Might look a bit funky to newcomers :)
```
$ nix-hash --type sha256 --to-base32 5b621b22931264c7e96c1f9597c3d507d79e059b8207b159fff7547f0b26aa81
10da4q5pym7pzxcv21w2kc2rxmq7sp1rg58zdklwfr0jjci1nqjv
```
