From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.monkeyhex: init at 1.7.1
Date: Wed, 13 Nov 2019 23:27:05 +0000
Message-ID: <64998.rc346057370@nixpkgs.nixlore.dev>
In-Reply-To: <64998.patch.dc73e2dd2498@nixpkgs.nixlore.dev>
References: <64998@nixpkgs.nixlore.dev> <64998.patch.dc73e2dd2498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64998#discussion_r346057370
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monkeyhex/default.nix b/pkgs/development/python-modules/monkeyhex/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  propagatedBuildInputs = [ future ];
> +
> +  # No tests in repo.
> +  doCheck = false;
> +
> +  # Verify import still works.
> +  pythonImportsCheck = [ "monkeyhex" ];
> +

Just a small nitpick, there is an extra newline here that shouldn't be needed. But everything else looks good.
