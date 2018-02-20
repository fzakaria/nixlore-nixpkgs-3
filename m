From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput-gestures: init at 2.32
Date: Tue, 20 Feb 2018 00:57:36 +0000
Message-ID: <34687.rc169197330@nixpkgs.nixlore.dev>
In-Reply-To: <34687.rc169195675@nixpkgs.nixlore.dev>
References: <34687@nixpkgs.nixlore.dev> <34687.rc169195675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34687#discussion_r169197330
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/libinput-gestures/default.nix b/pkgs/tools/inputmethods/libinput-gestures/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "libinput-gestures";
> +    rev = version;
> +    sha256 = "1by6sabx0s8sd9w5675gc26q7yccxnxxsjg4dqlb6nbs0vcg81s7";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase =

Everything after invoking `libinput-gestures-setup`?
