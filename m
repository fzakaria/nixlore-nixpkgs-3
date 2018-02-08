From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: Add QT_QPA_PLATFORM_PLUGIN_PATH
Date: Thu, 08 Feb 2018 11:45:31 +0000
Message-ID: <33146.c364087598@nixpkgs.nixlore.dev>
In-Reply-To: <33146@nixpkgs.nixlore.dev>
References: <33146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33146#issuecomment-364087598
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with @yegortimoshenko that I'd rather have this broken in nix-shell than anywhere else, it's quite sad that these applications can't be installed through nix-env anymore.

I don't understand; Qt applications *do* work in `nix-env`, they are broken in `nix-shell`.
