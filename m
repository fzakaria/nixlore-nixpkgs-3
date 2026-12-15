From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python314Packages.mcap: init at 1.7.0;python314Packages.mcap-ros2-support: init at 0.6.0; python314Packages.rosbag-resurrector: init at 0.9.0;
Date: Tue, 15 Dec 2026 10:48:13 +0000
Message-ID: <520196.rc4928100445@nixpkgs.nixlore.dev>
In-Reply-To: <520196.rc4917333520@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.rc4917333520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4928100445
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215104813.oKywzCvl_yapeAkiVeLJ-Wv4WMdEUmXFAsH6wMkPdPQ@z>

> diff --git a/pkgs/development/python-modules/mcap/default.nix b/pkgs/development/python-modules/mcap/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  doCheck = true;
> +  pythonImportsCheck = [ "mcap" ];
> +
> +  meta = {
> +    description = "MCAP Python library";
> +    changelog = "https://github.com/foxglove/mcap/releases/tag/releases/python/mcap/v${finalAttrs.version}";

done
