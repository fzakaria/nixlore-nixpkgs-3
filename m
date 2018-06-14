From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "haskellPackages.extend" and "haskellPackages.override" are incompatible
Date: Thu, 14 Jun 2018 15:12:55 +0000
Message-ID: <26561.c397331519@nixpkgs.nixlore.dev>
In-Reply-To: <26561@nixpkgs.nixlore.dev>
References: <26561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26561#issuecomment-397331519
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't use haskellPackages.extend :P You can use override, it's just annoying

It's getting ever more confusing.

https://github.com/NixOS/nixpkgs/issues/25887#issuecomment-304077409 recommends to use `extend`, this thread recommends not to use `extend`, what are the real guidelines now?
