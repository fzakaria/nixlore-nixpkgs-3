From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building ISO takes excessive amounts of time+memory
Date: Wed, 20 Mar 2019 19:29:53 +0000
Message-ID: <57984.c474994542@nixpkgs.nixlore.dev>
In-Reply-To: <57984@nixpkgs.nixlore.dev>
References: <57984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57984#issuecomment-474994542
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This occurs here too. ulimit seems ineffective in preventing the freeze, but SysRq+F (may need SysRq+R too) is useful to invoke the OOM-killer manually.

I tested it against nixos-19.03, so it's not particular to nixos-unstable.
