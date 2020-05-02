From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Cannot install due to HTTP 404 errors
Date: Sat, 02 May 2020 17:56:14 +0000
Message-ID: <86588.c622991205@nixpkgs.nixlore.dev>
In-Reply-To: <86588@nixpkgs.nixlore.dev>
References: <86588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86588#issuecomment-622991205
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right @pbogdan, #86358 fixed this. But unstable is 3 days old.
@setzer22: Either wait for unstable to update or install steam from master:
```
NIXPKGS_ALLOW_UNFREE=1 nix-env -f https://github.com/NixOS/nixpkgs/archive/master.tar.gz -iA steam
```
