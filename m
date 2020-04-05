From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmon: init at 1.0.0
Date: Sun, 05 Apr 2020 10:29:55 +0000
Message-ID: <84281.rc403681871@nixpkgs.nixlore.dev>
In-Reply-To: <84281.rc403575507@nixpkgs.nixlore.dev>
References: <84281@nixpkgs.nixlore.dev> <84281.rc403575507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84281#discussion_r403681871
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/kmon/default.nix b/pkgs/tools/system/kmon/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1zsgyigr6k0zqhhv0icpvvfij7r7fj0l2f77i5zh1vyb89pni50h";
> +  };
> +
> +  cargoSha256 = "15lj6ryll24xdmv8gil04prhcri2d3b1rxqjrwx70blfrlvvhxa8";
> +
> +  verifyCargoDeps = true;

Removed.
