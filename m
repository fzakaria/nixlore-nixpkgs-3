From: "benmccann" <benmccann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python314Packages.mcap: init at 1.7.0;python314Packages.mcap-ros2-support: init at 0.6.0; python314Packages.rosbag-resurrector: init at 0.9.0;
Date: Mon, 14 Dec 2026 17:33:14 +0000
Message-ID: <520196.rc4917324248@nixpkgs.nixlore.dev>
In-Reply-To: <520196.patch.4604bd676caf@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.patch.4604bd676caf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4917324248
X-GitHub-Login: benmccann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214173314.DEv1IpqcJJl6rZyRq9w9gpKqdjud_phm5Jg1vkHlc8U@z>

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
