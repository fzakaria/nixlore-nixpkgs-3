From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framac: 18 -> 19 and update why3
Date: Tue, 23 Jul 2019 20:15:05 +0000
Message-ID: <63494.rc306512190@nixpkgs.nixlore.dev>
In-Reply-To: <63494.patch.d82a0f228616@nixpkgs.nixlore.dev>
References: <63494@nixpkgs.nixlore.dev> <63494.patch.d82a0f228616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63494#discussion_r306512190
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/frama-c/default.nix b/pkgs/development/tools/analysis/frama-c/default.nix
> @@ -1,87 +1,76 @@
> [...]
> +    yojson
> +    biniou
> +    easy-format
> +    apron
> +    mlgmpidl
> +    why3
> +    menhir
> +    camlzip

num is missing here.
