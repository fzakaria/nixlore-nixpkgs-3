From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Sun, 06 Jan 2019 14:57:27 +0000
Message-ID: <53261.rc245511530@nixpkgs.nixlore.dev>
In-Reply-To: <53261.rc245488593@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev> <53261.rc245488593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#discussion_r245511530
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger-autosync/default.nix b/pkgs/applications/office/ledger-autosync/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "ledger-autosync";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "egh";
> +    repo = "ledger-autosync";
> +    rev = "d2c0e403b5a5cc8f312a0401210124eaf40a887b";

Done
