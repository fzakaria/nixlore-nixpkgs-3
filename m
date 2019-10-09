From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: fix builds on darwin
Date: Wed, 09 Oct 2019 16:41:56 +0000
Message-ID: <70841.r299548712@nixpkgs.nixlore.dev>
In-Reply-To: <70841@nixpkgs.nixlore.dev>
References: <70841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70841#pullrequestreview-299548712
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passes nix-review on x86_64-darwin
```
1 package are marked as broken and were skipped:
zoneminder

6 package were build:
diesel-cli lua51Packages.luadbi-mysql luaPackages.luadbi-mysql lua53Packages.luadbi-mysql luajitPackages.luadbi-mysql mysql
```
