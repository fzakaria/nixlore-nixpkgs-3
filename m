From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakounePlugins.kak-ansi: init at 0.2.1
Date: Mon, 09 Sep 2019 15:41:16 +0000
Message-ID: <64310.rc322314489@nixpkgs.nixlore.dev>
In-Reply-To: <64310.patch.eb824c144e81@nixpkgs.nixlore.dev>
References: <64310@nixpkgs.nixlore.dev> <64310.patch.eb824c144e81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64310#discussion_r322314489
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/kak-ansi.nix b/pkgs/applications/editors/kakoune/plugins/kak-ansi.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.2.1";
> +  src = fetchFromGitHub {
> +    owner = "eraserhd";
> +    repo = "kak-ansi";
> +    rev = "v${version}";
> +    sha256 = "0ddjih8hfyf6s4g7y46p1355kklaw1ydzzh61141i0r45wyb2d0d";
> +  };
> +  installPhase = ''

```suggestion

  installPhase = ''
```
