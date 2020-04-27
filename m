From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Mon, 27 Apr 2020 06:32:22 +0000
Message-ID: <85930.rc415545819@nixpkgs.nixlore.dev>
In-Reply-To: <85930.rc415477570@nixpkgs.nixlore.dev>
References: <85930@nixpkgs.nixlore.dev> <85930.rc415477570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930#discussion_r415545819
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dotnet-modules/python-language-server/format-deps.sh b/pkgs/development/dotnet-modules/python-language-server/format-deps.sh
> @@ -0,0 +1,34 @@
> +# Retrieve sha256 hashes for each dependency in and format fetchNuGet calls
> +echo "" > deps.nix
> +urlbase="https://www.nuget.org/api/v2/package"
> +cat << EOL

Done
