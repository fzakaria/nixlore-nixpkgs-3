From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Sun, 16 Feb 2020 02:46:31 +0000
Message-ID: <75584.rc379870787@nixpkgs.nixlore.dev>
In-Reply-To: <75584.rc379870442@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.rc379870442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r379870787
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/formats.nix b/lib/tests/formats.nix
> @@ -0,0 +1,186 @@
> +# to run these tests:
> +# nix-instantiate --eval --strict --read-write-mode nixpkgs/lib/tests/formats.nix

Yeah, I'm in the process of making it not depend on that
