From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypcap: init at 1.1.6
Date: Sun, 08 Oct 2017 19:10:45 +0000
Message-ID: <30226.rc143363551@nixpkgs.nixlore.dev>
In-Reply-To: <30226.rc143362811@nixpkgs.nixlore.dev>
References: <30226@nixpkgs.nixlore.dev> <30226.rc143362811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30226#discussion_r143363551
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17594,6 +17594,48 @@ in {
> [...]
> +
> +    doCheck = false;
> +
> +    meta = {
> +      homepage = https://github.com/pynetwork/pypcap;
> +      description = "Simplified object-oriented Python wrapper for libpcap";
> +      license = licenses.bsd3;
> +    };

Sorry, forgot this one. Should be fixed now.
