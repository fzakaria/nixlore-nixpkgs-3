From: "masipcat" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Sun, 24 May 2020 17:47:21 +0000
Message-ID: <88767.rc429659359@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc429652962@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc429652962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r429659359
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +  pname = "phosh";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitLab {
> +    domain = "source.puri.sm";
> +    owner = "Librem5";
> +    repo = pname;
> +    rev = "v${version}";

Oh, I see. Should I use again the commit hash or I duplicate the `rev` value with `v0.0.0%2Bgit20200420` ?
