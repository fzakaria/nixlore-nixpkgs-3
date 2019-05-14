From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin.dde-file-manager: init at 4.8.6.2
Date: Tue, 14 May 2019 19:00:27 +0000
Message-ID: <61366.rc283952768@nixpkgs.nixlore.dev>
In-Reply-To: <61366.rc283495017@nixpkgs.nixlore.dev>
References: <61366@nixpkgs.nixlore.dev> <61366.rc283495017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61366#discussion_r283952768
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-file-manager/default.nix b/pkgs/desktops/deepin/dde-file-manager/default.nix
> @@ -0,0 +1,235 @@
> [...]
> +    "QMAKE_CFLAGS_ISYSTEM="
> +
> +    # Disable ffmpeg
> +    "CONFIG+=DISABLE_FFMPEG"
> +
> +    # For now disable deepin-anything module, a kernel module for
> +    # vfs_change monitoring to provide fast file indexing feature
> +    "CONFIG+=DISABLE_ANYTHING"

It was failing to build. Fixed now.
