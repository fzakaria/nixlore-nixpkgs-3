From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Tue, 01 Sep 2020 15:49:28 +0000
Message-ID: <49413.rc481245532@nixpkgs.nixlore.dev>
In-Reply-To: <49413.patch.090305169db0@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.patch.090305169db0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r481245532
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
> @@ -27,6 +28,23 @@ in
>            default = false;
>            description = ''
>              Open ports in the firewall for Mirakurun.
> +
> +            <warning>
> +              <para>
> +                It is generally advised against exposing Mirakurun to the open

same wording comments as before apply here.
