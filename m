From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slycot: init at 0.7.1
Date: Mon, 12 Oct 2026 18:15:18 +0000
Message-ID: <421765.rc4251055675@nixpkgs.nixlore.dev>
In-Reply-To: <421765.patch.164815bda4e0@nixpkgs.nixlore.dev>
References: <421765@nixpkgs.nixlore.dev> <421765.patch.164815bda4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421765#discussion_r4251055675
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261012181518.gFCd5FW0hZHZE0EkfP2Cb7lYgrWlc0IVsq4E0QLsV_U@z>

> diff --git a/pkgs/development/python-modules/slycot/default.nix b/pkgs/development/python-modules/slycot/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  nativeCheckInputs = [
> +    pytest-timeout
> +    pytestCheckHook
> +    scipy
> +  ];
> +
> +  postInstall = ''
> +    pythonRemoveTestsDir

Isn't that run automatically?
