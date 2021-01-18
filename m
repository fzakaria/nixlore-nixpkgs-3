From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feed2mail: init at 2020-03-10
Date: Mon, 18 Jan 2021 00:09:27 +0000
Message-ID: <82268.rc559260949@nixpkgs.nixlore.dev>
In-Reply-To: <82268.patch.e2d1890b08f6@nixpkgs.nixlore.dev>
References: <82268@nixpkgs.nixlore.dev> <82268.patch.e2d1890b08f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82268#discussion_r559260949
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/feed2mail/default.nix b/pkgs/tools/misc/feed2mail/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/jonashaag/feed2mail";
> +    description = "not-that-messy rss2email clone";
> +    license = licenses.isc;
> +    maintainers = with maintainers; [ matthiasbeyer ];
> +  };
> +}
> +

One final new line to much.
