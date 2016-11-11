From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stanchion: add to nixpkgs
Date: Fri, 11 Nov 2016 10:38:07 +0000
Message-ID: <20128.rc87568324@nixpkgs.nixlore.dev>
In-Reply-To: <20128.patch.f7c097556ba9@nixpkgs.nixlore.dev>
References: <20128@nixpkgs.nixlore.dev> <20128.patch.f7c097556ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20128#discussion_r87568324
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/riak-cs/stanchion.nix b/pkgs/servers/nosql/riak-cs/stanchion.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    maintainers = with maintainers; [ mdaiter ];
> +    description = "Manager for Riak CS";
> +    platforms   = [ "x86_64-linux" ];

this does not look that platform specific,  is this only supported on linux?
