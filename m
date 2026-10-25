From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Sun, 25 Oct 2026 11:39:06 +0000
Message-ID: <576743.rc4370706128@nixpkgs.nixlore.dev>
In-Reply-To: <576743.patch.5bb7f72f8e4c@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.patch.5bb7f72f8e4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r4370706128
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025113906.s6SIQZtAVVeBdz4S5Viq1swNfsPm466hqT6u7b0ehdU@z>

> diff --git a/pkgs/by-name/mi/mitos-unwrapped/package.nix b/pkgs/by-name/mi/mitos-unwrapped/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +      rm -rf $out/grammars
> +    '';
> +  in
> +  {
> +    pname = "mitos-unwrapped";
> +    version = "0.1.2";
> +
> +    __structuredAttrs = true;

`strictDeps = true`
