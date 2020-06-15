From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: init at 3.4.1
Date: Mon, 15 Jun 2020 19:35:17 +0000
Message-ID: <87258.rc440401334@nixpkgs.nixlore.dev>
In-Reply-To: <87258.patch.a937391fac7e@nixpkgs.nixlore.dev>
References: <87258@nixpkgs.nixlore.dev> <87258.patch.a937391fac7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87258#discussion_r440401334
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -0,0 +1,187 @@
> [...]
> +    longDescription = ''
> +      code-server is VS Code running on a remote server, accessible through the
> +      browser.
> +    '';
> +    homepage = "https://github.com/cdr/code-server";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ offline ];
> +    platforms = ["x86_64-linux"];

Since this is marked as x86_64 we can remove the aarch64 checksum above.
