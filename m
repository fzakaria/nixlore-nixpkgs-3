From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Mon, 07 Aug 2017 12:33:48 +0000
Message-ID: <27657.c320651211@nixpkgs.nixlore.dev>
In-Reply-To: <27657@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-320651211
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely occuring for me on master..
```
...
error: build of ‘/nix/store/4nmmzacmpv9ny7f3hasgp47is0s0ynkh-kidletime-5.36.0.drv’ failed
 ✘  ~/d/nixpkgs-upstream # git rev-parse HEAD
2203908e5fa7529183f43b6a9e7e11559b1fcde6
```
