From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build of haskellPackages.hatex-guide appears broken
Date: Fri, 24 Mar 2017 16:42:31 +0000
Message-ID: <21192.c289076321@nixpkgs.nixlore.dev>
In-Reply-To: <21192@nixpkgs.nixlore.dev>
References: <21192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21192#issuecomment-289076321
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs to set `export HOME=$(pwd)` or similar.
