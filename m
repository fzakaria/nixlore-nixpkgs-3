From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwc: init at 0.22-4
Date: Fri, 12 Jun 2020 08:36:42 +0000
Message-ID: <88975.rc439285584@nixpkgs.nixlore.dev>
In-Reply-To: <88975.patch.9ce3f7909d47@nixpkgs.nixlore.dev>
References: <88975@nixpkgs.nixlore.dev> <88975.patch.9ce3f7909d47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88975#discussion_r439285584
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gwc/default.nix b/pkgs/applications/audio/gwc/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkgconfig
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "a gui application to remove noise (hiss, pops and clicks) from audio files";

```suggestion
    description = "GUI application for removing noise (hiss, pops and clicks) from audio files";
```
