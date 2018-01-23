From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mrtrix3: init at 0.3.16
Date: Tue, 23 Jan 2018 12:14:04 +0000
Message-ID: <33892.rc163225121@nixpkgs.nixlore.dev>
In-Reply-To: <33892.patch.765efa3b53f2@nixpkgs.nixlore.dev>
References: <33892@nixpkgs.nixlore.dev> <33892.patch.765efa3b53f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33892#discussion_r163225121
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/mrtrix/default.nix b/pkgs/applications/science/biology/mrtrix/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    owner = "MRtrix3";
> +    repo = "mrtrix3";
> +    rev = "${version}";
> +    sha256 = "1h2r1i6qs09cpb476cqwk5fcq7q2g4cqrzadavvf3bz66dr81ir8";
> +  };
> +
> +  nativeBuildInputs = [
> +    qt56.qmake

You can remove the `qt56.` prefix from `qmake`, `qtscript`, and `qtsvg`.
