From: "benmccann" <benmccann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python314Packages.mcap: init at 1.7.0;python314Packages.mcap-ros2-support: init at 0.6.0; python314Packages.rosbag-resurrector: init at 0.9.0;
Date: Mon, 14 Dec 2026 17:32:47 +0000
Message-ID: <520196.rc4917317709@nixpkgs.nixlore.dev>
In-Reply-To: <520196.patch.40f6e7e4dbf9@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.patch.40f6e7e4dbf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4917317709
X-GitHub-Login: benmccann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214173247.7iCB-4KGEdRHN35eZS8PCDLiVTxg_E0p9-rdnOsjF4E@z>

> diff --git a/pkgs/development/python-modules/mcap/default.nix b/pkgs/development/python-modules/mcap/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  dependencies = [
> +    lz4
> +    zstandard
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  doCheck = true;

 doCheck = true; is the default and can be removed
