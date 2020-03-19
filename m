From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xmage: init at 1.4.42V6
Date: Thu, 19 Mar 2020 19:13:59 +0000
Message-ID: <82655.rc395260819@nixpkgs.nixlore.dev>
In-Reply-To: <82655.patch.44acb46a7311@nixpkgs.nixlore.dev>
References: <82655@nixpkgs.nixlore.dev> <82655.patch.44acb46a7311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82655#discussion_r395260819
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xmage/default.nix b/pkgs/games/xmage/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +    chmod +x $out/bin/xmage
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Magic Another Game Engine";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ matthiasbeyer ];

add homepage please
