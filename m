From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 3proxy: init at 0.8.13
Date: Fri, 15 Nov 2019 09:38:49 +0000
Message-ID: <67507.rc346734713@nixpkgs.nixlore.dev>
In-Reply-To: <67507.rc345033515@nixpkgs.nixlore.dev>
References: <67507@nixpkgs.nixlore.dev> <67507.rc345033515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67507#discussion_r346734713
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/3proxy.nix b/nixos/modules/services/networking/3proxy.nix
> @@ -0,0 +1,422 @@
> [...]
> +        Example users file with md5-crypted passwords:
> +
> +        <para>
> +          "test1:CR:$1$tFkisVd2$1GA8JXkRmTXdLDytM/i3a1"
> +          "test2:CR:$1$rkpibm5J$Aq1.9VtYAn0JrqZ8M.1ME."
> +        </para>
> +
> +        You can generate md5-crypted passwords via https://unix4lyfe.org/crypt/

That is surprising enough to mention as a comment then, in my opinion
