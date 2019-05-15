From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [WIP] vscodium: init at 1.33.1
Date: Wed, 15 May 2019 13:51:02 +0000
Message-ID: <60423.c492663249@nixpkgs.nixlore.dev>
In-Reply-To: <60423@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423#issuecomment-492663249
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I tried to do something, both vscodium and vscode can build atm but I am wondering how I can access variables from `generix.nix` in `vscodium.nix` and `vscode.nix`, like `plat` or `package_fmt`. (c.f. my comments in these files)

You could put those definitions into a separate "common.nix" as an attrset and then import that.
