From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: refactor
Date: Sat, 11 May 2019 13:39:43 +0000
Message-ID: <60664.rc283097055@nixpkgs.nixlore.dev>
In-Reply-To: <60664.rc280287432@nixpkgs.nixlore.dev>
References: <60664@nixpkgs.nixlore.dev> <60664.rc280287432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60664#discussion_r283097055
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/doc/tests/gui-01.nix b/pkgs/tools/security/ghidra/doc/tests/gui-01.nix
> @@ -0,0 +1,16 @@
> +# Expected result:
> +# A Ghidra GUI instance should start with the scala loader plugin listed under
> +#  File -> Install Extensions
> +let pkgs = import <nixpkgs> {}; in

A few days later, it hit me what you wanted. It feels kind of dirty but it makes sense.
