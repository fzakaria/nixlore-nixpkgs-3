From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stanchion: add to nixpkgs
Date: Fri, 11 Nov 2016 14:32:21 +0000
Message-ID: <20128.rc87596061@nixpkgs.nixlore.dev>
In-Reply-To: <20128.rc87568324@nixpkgs.nixlore.dev>
References: <20128@nixpkgs.nixlore.dev> <20128.rc87568324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20128#discussion_r87596061
X-GitHub-Login: mdaiter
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

For now, with this configuration, yes. However, in the future we can write code for MacOS as well.
