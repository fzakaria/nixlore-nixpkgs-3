From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webmacs: init at version 0.8
Date: Thu, 19 Sep 2019 12:27:49 +0000
Message-ID: <69088.rc326145320@nixpkgs.nixlore.dev>
In-Reply-To: <69088.rc326129180@nixpkgs.nixlore.dev>
References: <69088@nixpkgs.nixlore.dev> <69088.rc326129180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69088#discussion_r326145320
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webmacs/default.nix b/pkgs/applications/networking/browsers/webmacs/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    # The following are listed in test-requirements.txt but appear not
> +    # to be needed at present:
> +
> +    # py3pk.pytest-mock
> +    # py3pk.flake8
> +  ];
> +
> +  checkPhase = "pytest";

`pytest` is not the default test runner.
