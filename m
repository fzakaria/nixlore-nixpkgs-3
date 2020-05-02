From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forked-daapd: init at 27.2
Date: Sat, 02 May 2020 11:34:13 +0000
Message-ID: <85550.rc418947579@nixpkgs.nixlore.dev>
In-Reply-To: <85550.patch.ba5657f53ae3@nixpkgs.nixlore.dev>
References: <85550@nixpkgs.nixlore.dev> <85550.patch.ba5657f53ae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85550#discussion_r418947579
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/forked-daapd/default.nix b/pkgs/servers/forked-daapd/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +                     "--enable-spotify"
> +                     "--with-pulseaudio"
> +                   ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://ejurgensen.github.io/forked-daapd;

Please put the URL in the `homepage` field into quotes (RFC45).
