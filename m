From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.input-overlay: init at 5.0.0
Date: Fri, 11 Nov 2022 14:00:32 +0000
Message-ID: <87521.rc1020244396@nixpkgs.nixlore.dev>
In-Reply-To: <87521.patch.005798c998d4@nixpkgs.nixlore.dev>
References: <87521@nixpkgs.nixlore.dev> <87521.patch.005798c998d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87521#discussion_r1020244396
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
> @@ -0,0 +1,47 @@
> +{ stdenv, lib

Should the file be `obs-input-overlay.nix` named?
