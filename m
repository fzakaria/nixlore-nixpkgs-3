From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [backport] renpy: 7.1.3 -> 7.2.0
Date: Thu, 11 Apr 2019 08:11:40 +0000
Message-ID: <59274.r225385920@nixpkgs.nixlore.dev>
In-Reply-To: <59274@nixpkgs.nixlore.dev>
References: <59274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59274#pullrequestreview-225385920
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@erosennin The commit should be picked with
```
git cherry-pick -xe
```
> https://nixos.org/nixpkgs/manual/#submitting-changes-stable-release-branches
>
