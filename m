From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect packages names or versions according to repology
Date: Wed, 09 Oct 2019 06:27:50 +0000
Message-ID: <68531.c539855997@nixpkgs.nixlore.dev>
In-Reply-To: <68531@nixpkgs.nixlore.dev>
References: <68531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68531#issuecomment-539855997
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would it be useful to have this field report "outdated" as well ?
For instance we have many love packages:
```
  love_0_7 = callPackage ../development/interpreters/love/0.7.nix { lua=lua5_1; };
  love_0_8 = callPackage ../development/interpreters/love/0.8.nix { lua=lua5_1; };
  love_0_9 = callPackage ../development/interpreters/love/0.9.nix { };
```
0_7 and 0_8 could be marked "outdated" (by 0_9).

I don't think it is but I prefer to mention it now.
