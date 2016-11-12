From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stanchion: add to nixpkgs
Date: Sat, 12 Nov 2016 17:40:40 +0000
Message-ID: <20128.rc87696745@nixpkgs.nixlore.dev>
In-Reply-To: <20128.rc87568324@nixpkgs.nixlore.dev>
References: <20128@nixpkgs.nixlore.dev> <20128.rc87568324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20128#discussion_r87696745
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

right, I missed the pam build input before just leave it like this for now.
