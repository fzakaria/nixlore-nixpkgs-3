From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnuradio: [3.7.10.1->3.7.11] [Enable Darwin support]
Date: Mon, 03 Jul 2017 19:49:07 +0000
Message-ID: <26144.c312722059@nixpkgs.nixlore.dev>
In-Reply-To: <26144@nixpkgs.nixlore.dev>
References: <26144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26144#issuecomment-312722059
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like `nix-shell -p gnuradio -p gnuradio-osmosdr` can only work with a `setupHook`. That wouldn't be run when installing these individual items in a profile. For that, you would need to perform a composition in some other way.
