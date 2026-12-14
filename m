From: "benmccann" <benmccann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python314Packages.mcap: init at 1.7.0;python314Packages.mcap-ros2-support: init at 0.6.0; python314Packages.rosbag-resurrector: init at 0.9.0;
Date: Mon, 14 Dec 2026 17:33:14 +0000
Message-ID: <520196.rc4917324248@nixpkgs.nixlore.dev>
In-Reply-To: <520196.patch.5f9c886dffc4@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.patch.5f9c886dffc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4917324248
X-GitHub-Login: benmccann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214173314.0ZVKas6j7lmKN4iKzGqkGuhFtxJqfsFY7ZTFTYxaSEI@z>

> diff --git a/pkgs/development/python-modules/mcap-ros2-support/default.nix b/pkgs/development/python-modules/mcap-ros2-support/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    setuptools-scm
> +  ];
> +
> +  dependencies = [ mcap ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  doCheck = true;

 doCheck = true; is the default and can be removed
