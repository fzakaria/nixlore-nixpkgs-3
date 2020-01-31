From: "xiorcale" <xiorcale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphui: init at 1.1.1
Date: Fri, 31 Jan 2020 09:10:09 +0000
Message-ID: <78021.rc373378020@nixpkgs.nixlore.dev>
In-Reply-To: <78021.rc373268847@nixpkgs.nixlore.dev>
References: <78021@nixpkgs.nixlore.dev> <78021.rc373268847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78021#discussion_r373378020
X-GitHub-Login: xiorcale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/graphui/default.nix b/pkgs/applications/graphics/graphui/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Graph visualization based on graphviz";
> +    homepage = "https://github.com/artemanufrij/graphui";
> +    maintainers = with maintainers; [ kjuvi ] ++ pantheon.maintainers;
> +    platforms = platforms.linux;
> +    license = licenses.lgpl2Plus;

I opened an issue: https://github.com/artemanufrij/graphui/issues/18
