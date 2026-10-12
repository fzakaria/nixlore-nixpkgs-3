From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slycot: init at 0.7.0
Date: Mon, 12 Oct 2026 18:16:28 +0000
Message-ID: <421765.rc4251064049@nixpkgs.nixlore.dev>
In-Reply-To: <421765.patch.164815bda4e0@nixpkgs.nixlore.dev>
References: <421765@nixpkgs.nixlore.dev> <421765.patch.164815bda4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421765#discussion_r4251064049
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261012181628.II-bKIfx3iKROlDdAuQ2xvKveM3QcqfSNOg5pfUOWPw@z>

> diff --git a/pkgs/development/python-modules/slycot/default.nix b/pkgs/development/python-modules/slycot/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    repo = "slycot";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-NOoxgOCng6fTaRP+oTS4aoQlHES8ZwD8iKYJ3CS1waQ=";
> +    fetchSubmodules = true;
> +  };
> +
> +  build-system = [
> +    ninja

```suggestion

```
Why not in nativeBuildInputs?
