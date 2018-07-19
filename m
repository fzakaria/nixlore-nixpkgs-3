From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell builder: Use $abi/$libname as --libsubdir
Date: Thu, 19 Jul 2018 22:19:19 +0000
Message-ID: <42224.c406431904@nixpkgs.nixlore.dev>
In-Reply-To: <42224@nixpkgs.nixlore.dev>
References: <42224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42224#issuecomment-406431904
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We rely on `ghcWithPackages` for our nix-shells
