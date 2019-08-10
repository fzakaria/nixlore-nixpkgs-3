From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maestral: init at 0.2.6
Date: Sat, 10 Aug 2019 16:07:29 +0000
Message-ID: <66420.rc312707778@nixpkgs.nixlore.dev>
In-Reply-To: <66420.patch.a67aec1746b8@nixpkgs.nixlore.dev>
References: <66420@nixpkgs.nixlore.dev> <66420.patch.a67aec1746b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66420#discussion_r312707778
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/maestral/default.nix b/pkgs/applications/networking/maestral/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  # no tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Open-source Dropbox client for macOS and Linux";
> +    license = licenses.mit;
> +    maintainer = with maintainers; [ peterhoeg ];

should be maintainers instead of maintainer
