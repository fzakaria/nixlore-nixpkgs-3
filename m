From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make `nix-env -qa` include unfree packages
Date: Sat, 10 Jan 2015 19:45:11 +0000
Message-ID: <5628.c69469083@nixpkgs.nixlore.dev>
In-Reply-To: <5628@nixpkgs.nixlore.dev>
References: <5628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5628#issuecomment-69469083
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scenario: User just installed nix(os) and ran some `nix-env -q`.

Three part warning at the bottom of output:
1. Either:
   1. "unfree packages are not queried."
   2.  "unfree packages matched your query but are omitted."
2. "Set `nix.warnOnUnfreeInQuery` to false to silence this warning."
3. "Set `config.allowUnfree` in blabla to include unfree packages"

Obviously details need to be figured out but the general idea is hopefully clear.
