From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: trivial spelling fixes
Date: Wed, 19 Apr 2017 22:26:57 +0000
Message-ID: <25031.rc112328660@nixpkgs.nixlore.dev>
In-Reply-To: <25031.patch.5989515b9410@nixpkgs.nixlore.dev>
References: <25031@nixpkgs.nixlore.dev> <25031.patch.5989515b9410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25031#discussion_r112328660
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -148,7 +148,7 @@ rec {
>      let found = filter pred list;
>      in if found == [] then default else head found;
>  
> -  /* Return true iff function `pred' returns true for at least element

"iff" is a short-hand for "if and only if" (using just "if" here suggests that the function could return true in other cases as well)
