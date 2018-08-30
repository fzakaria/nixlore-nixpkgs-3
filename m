From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kythe: init at 0.0.28
Date: Thu, 30 Aug 2018 15:14:34 +0000
Message-ID: <45778.rc214071285@nixpkgs.nixlore.dev>
In-Reply-To: <45778.patch.1177d9f49925@nixpkgs.nixlore.dev>
References: <45778@nixpkgs.nixlore.dev> <45778.patch.1177d9f49925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45778#discussion_r214071285
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kythe/default.nix b/pkgs/development/tools/kythe/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  doCheck = false;
> +
> +  buildPhase = ''
> +  '';
> +
> +  testPhase = ''
> +  '';
> +

There is no `testPhase`, so this can be removed.  `doCheck=false` is enough to disable tests.
