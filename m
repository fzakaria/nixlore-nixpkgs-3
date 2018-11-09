From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wownero: init at 0.4.0.0
Date: Fri, 09 Nov 2018 19:14:35 +0000
Message-ID: <49138.rc232362932@nixpkgs.nixlore.dev>
In-Reply-To: <49138.rc231786874@nixpkgs.nixlore.dev>
References: <49138@nixpkgs.nixlore.dev> <49138.rc231786874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49138#discussion_r232362932
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/wownero.nix b/pkgs/applications/altcoins/wownero.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +      Wownero is a fairly launched coin with no premine.
> +
> +      It’s not a fork of another blockchain. With its own genesis block there is no degradation of privacy caused by ring signatures using different participants for the same transaction outputs.
> +
> +      Unlike opposing forks.
> +    '';
> +    homepage    = https://wownero.org/;

Thanks, reported in the IRC, but it should be fixed soon.
