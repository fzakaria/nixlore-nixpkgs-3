From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] stdenv: inherit `src.meta` to allow moving most of `meta` into `src.meta`
Date: Mon, 19 Feb 2018 15:27:36 +0000
Message-ID: <35075.c366725685@nixpkgs.nixlore.dev>
In-Reply-To: <35075@nixpkgs.nixlore.dev>
References: <35075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35075#issuecomment-366725685
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's postpone the discussion around `pkgs/development/mobile/androidenv/platform-tools.nix` and fetchurl. The rest of the code makes sense and could be merged already. I would also like to have a multi-fetcher but it has to be fleshed out a bit more.
