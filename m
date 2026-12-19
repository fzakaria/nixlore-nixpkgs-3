From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcap-ros2-support: init at 0.6.0; python3Packages.rosbag-resurrector: init at 0.9.0; rosbag-resurrector: init at 0.9.0
Date: Sat, 19 Dec 2026 18:46:42 +0000
Message-ID: <520196.rc4989411716@nixpkgs.nixlore.dev>
In-Reply-To: <520196.rc4989317109@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.rc4989317109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4989411716
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219184642.VAo8rdNobb9Busc1Se_ilMHDZn4W8lcBJvY3LsqIrW4@z>

> diff --git a/pkgs/development/python-modules/mcap-ros2-support/default.nix b/pkgs/development/python-modules/mcap-ros2-support/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "mcap_ros2" ];
> +
> +  meta = {
> +    changelog = "https://github.com/foxglove/mcap/releases/tag/${finalAttrs.src.tag}";
> +    description = "mcap-ros2-support Python library";

I've just tried don't to be creative and use the official description. I've changed it now. should be more descriptive, I hope. You're right. I spend more time in getting a package to work than try to explain it. Sorry. BTW, you're referring to an issue that isn't even related to python.
