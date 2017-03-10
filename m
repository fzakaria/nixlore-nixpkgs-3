From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: Use CA bundle in nix default profile by default
Date: Fri, 10 Mar 2017 21:01:17 +0000
Message-ID: <23723.c285783469@nixpkgs.nixlore.dev>
In-Reply-To: <23723@nixpkgs.nixlore.dev>
References: <23723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23723#issuecomment-285783469
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is for the cases when Nix profile is not sourced? Makes sense. But we'd need to patch git, etc as well then.
