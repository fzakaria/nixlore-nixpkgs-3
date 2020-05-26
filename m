From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Tue, 26 May 2020 09:40:51 +0000
Message-ID: <88767.rc430285936@nixpkgs.nixlore.dev>
In-Reply-To: <88767.patch.323d7d7912bd@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.patch.323d7d7912bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r430285936
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/squeekboard/desktop-in.patch b/pkgs/applications/misc/squeekboard/desktop-in.patch
> @@ -0,0 +1,11 @@
> +--- a/data/sm.puri.Squeekboard.desktop.in	2020-05-24 20:47:02.034168109 +0200
> ++++ b/data/sm.puri.Squeekboard.desktop.in	2020-05-24 20:47:36.317506736 +0200
> +@@ -2,7 +2,7 @@
> + Name=Squeekboard
> + GenericName=Squeekboard Virtual Keyboard
> + Comment=Virtual Keyboard
> +-Exec=squeekboard
> ++Exec=@squeekboard@/bin/squeekboard

We can have upstreams build system directly substitute this. I opened https://source.puri.sm/Librem5/squeekboard/-/merge_requests/352.
