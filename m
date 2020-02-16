From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Sun, 16 Feb 2020 02:37:11 +0000
Message-ID: <75584.rc379870442@nixpkgs.nixlore.dev>
In-Reply-To: <75584.r359376577@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.r359376577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r379870442
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/formats.nix b/lib/tests/formats.nix
> @@ -0,0 +1,186 @@
> +# to run these tests:
> +# nix-instantiate --eval --strict --read-write-mode nixpkgs/lib/tests/formats.nix

yeah, `--read-write-mode` is a good indicator that this depends on import-from-derivation.
