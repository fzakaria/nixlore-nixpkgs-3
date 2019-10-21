From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt.qps: 1.10.20 -> 2.0.0
Date: Mon, 21 Oct 2019 01:17:50 +0000
Message-ID: <71158.rc336812190@nixpkgs.nixlore.dev>
In-Reply-To: <71158.rc336788625@nixpkgs.nixlore.dev>
References: <71158@nixpkgs.nixlore.dev> <71158.rc336788625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71158#discussion_r336812190
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/qps/default.nix b/pkgs/desktops/lxqt/qps/default.nix
> @@ -3,24 +3,25 @@
> [...]
>    meta = with lib; {
> -    description = "The Qt process manager";
> +    description = "Qt based process manager
> +";
>      homepage = https://github.com/lxqt/qps;
>      license = licenses.gpl2;
> -    maintainers = with maintainers; [ romildo ];
>      platforms = with platforms; unix;

Done.
