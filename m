From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmon: init at 1.0.0
Date: Sat, 04 Apr 2020 23:42:35 +0000
Message-ID: <84281.rc403577323@nixpkgs.nixlore.dev>
In-Reply-To: <84281.rc403575507@nixpkgs.nixlore.dev>
References: <84281@nixpkgs.nixlore.dev> <84281.rc403575507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84281#discussion_r403577323
X-GitHub-Login: bhipple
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

It does not; it's now the default, so you can delete it entirely.  (I've already removed its reference from the manual, and there are 0 calls to it in the NixPkgs tree now.)
