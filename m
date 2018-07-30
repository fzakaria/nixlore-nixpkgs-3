From: "jirfag" <jirfag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: init at 1.9.2
Date: Mon, 30 Jul 2018 07:45:46 +0000
Message-ID: <44205.rc206039901@nixpkgs.nixlore.dev>
In-Reply-To: <44205@nixpkgs.nixlore.dev>
References: <44205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44205#discussion_r206039901
X-GitHub-Login: jirfag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/golangci-lint/deps.nix b/pkgs/development/tools/golangci-lint/deps.nix
> @@ -0,0 +1,498 @@
> +# file generated from Gopkg.lock using dep2nix (https://github.com/nixcloud/dep2nix)
> +[

Why do you need this file? Vendor dir is already in git of golangci-lint: no need to fetch dependencies
