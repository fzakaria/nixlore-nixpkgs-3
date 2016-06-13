From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Rework goPackages
Date: Mon, 13 Jun 2016 16:26:18 +0000
Message-ID: <16017.c225633686@nixpkgs.nixlore.dev>
In-Reply-To: <16017@nixpkgs.nixlore.dev>
References: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017#issuecomment-225633686
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a big fan of the common libs.json.

nix already de-duplicates the derivations if any similar dependency is shared (and it's only at build time). And git already compresses the code in the pack files. I think we'll find out that libs.json is more maintenance that it's really worth but we'll see.
