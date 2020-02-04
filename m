From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-emoji-blob-bin: init at 2019-06-14-Emoji-12
Date: Tue, 04 Feb 2020 12:09:29 +0000
Message-ID: <69734.rc374633205@nixpkgs.nixlore.dev>
In-Reply-To: <69734.rc361019738@nixpkgs.nixlore.dev>
References: <69734@nixpkgs.nixlore.dev> <69734.rc361019738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69734#discussion_r374633205
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -125,4 +125,27 @@ in
>        maintainers = with maintainers; [ mathnerd314 ];
>      };
>    };
> +  noto-fonts-emoji-blob = stdenv.mkDerivation rec {

Yes, you're right - I forgot about that when I made this PR but I'll fix it right away!
