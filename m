From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buku: 2.8 -> 2.9
Date: Sat, 08 Apr 2017 10:01:39 +0000
Message-ID: <24730.rc110515039@nixpkgs.nixlore.dev>
In-Reply-To: <24730.patch.c2a0f2584acb@nixpkgs.nixlore.dev>
References: <24730@nixpkgs.nixlore.dev> <24730.patch.c2a0f2584acb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24730#discussion_r110515039
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/buku/default.nix b/pkgs/applications/misc/buku/default.nix
> @@ -31,7 +32,7 @@ with pythonPackages; buildPythonApplication rec {
>      homepage = https://github.com/jarun/Buku;
>      license = licenses.gpl3;
>      platforms = platforms.linux;
> -    maintainers = with maintainers; [ matthiasbeyer ];
> +    maintainers = with maintainers; [ matthiasbeyer infinisil ];

Hey! You don't need to put yourself into the maintainers array, if you don't want to! If you want to, yes, feel free, I appreciate that! But I want you to know that you do not have to! :smile:
