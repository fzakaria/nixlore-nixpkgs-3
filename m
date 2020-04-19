From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] xfce: update most packages
Date: Sun, 19 Apr 2020 22:04:28 +0000
Message-ID: <85318.c616232534@nixpkgs.nixlore.dev>
In-Reply-To: <85318@nixpkgs.nixlore.dev>
References: <85318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85318#issuecomment-616232534
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, how are we going to handle migration for [eb19356](https://github.com/NixOS/nixpkgs/commit/eb19356524763a01d7d5536b3bb9b93df7ca1173) ?

Maybe just throw  message:

``` nix
  xfce4-dict-plugin = throw "xfce4-dict-plugin is now part of xfce4-dict.";
```
