From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.sexpr: fails to build on Darwin
Date: Fri, 03 Aug 2018 00:02:55 +0000
Message-ID: <44324.c410104008@nixpkgs.nixlore.dev>
In-Reply-To: <44324@nixpkgs.nixlore.dev>
References: <44324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44324#issuecomment-410104008
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sexpr` is old, broken and has no issue-tracker. [I did manage to fix it](https://github.com/NixOS/nixpkgs/commit/3328ea77492edff2aed1827fb435ecceb68e430d).
