From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 262.2 -> 263
Date: Sun, 27 Dec 2026 12:26:56 +0000
Message-ID: <594575.rc5066247049@nixpkgs.nixlore.dev>
In-Reply-To: <594575.patch.7862dfd2634a@nixpkgs.nixlore.dev>
References: <594575@nixpkgs.nixlore.dev> <594575.patch.7862dfd2634a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594575#discussion_r5066247049
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7171,10 +7186,13 @@ with pkgs;
>      withPortabled = false;
>      withRemote = false;
>      withResolved = false;
> +    withRust = false;

`withReport = false;` is missing, I believe.
