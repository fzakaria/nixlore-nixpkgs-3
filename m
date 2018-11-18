From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvd-vr: init at 0.9.7
Date: Sun, 18 Nov 2018 23:52:05 +0000
Message-ID: <50626.rc234469011@nixpkgs.nixlore.dev>
In-Reply-To: <50626.patch.b74f46eb359b@nixpkgs.nixlore.dev>
References: <50626@nixpkgs.nixlore.dev> <50626.patch.b74f46eb359b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50626#discussion_r234469011
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/dvd-vr/default.nix b/pkgs/tools/cd-dvd/dvd-vr/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://www.pixelbeat.org/programs/dvd-vr/;
> +    downloadPage = https://www.pixelbeat.org/programs/dvd-vr/;
> +    description = "A utility to identify and optionally copy recordings from a DVD-VR format disc";
> +    license = licenses.gpl2;
> +    maintainer = with maintainers; [ fgaz ];

```suggestion
    maintainers = with maintainers; [ fgaz ];
```
