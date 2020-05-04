From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser crashes opening about:support and shows "Gah! tab crashed" (nixos-20.03)
Date: Mon, 04 May 2020 20:12:02 +0000
Message-ID: <86356.c623680395@nixpkgs.nixlore.dev>
In-Reply-To: <86356@nixpkgs.nixlore.dev>
References: <86356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86356#issuecomment-623680395
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that at this point it'd be appropriate to revert the commit that added hardened alloc support, with a note as to why, maybe opening an issue to track work (if anyone cares) to make hardened malloc work with tbb/firefox.
