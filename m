From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m4b-tool: init at 0.4.2
Date: Sun, 29 Nov 2020 04:58:58 +0000
Message-ID: <87957.rc532155891@nixpkgs.nixlore.dev>
In-Reply-To: <87957.patch.05714b0165d9@nixpkgs.nixlore.dev>
References: <87957@nixpkgs.nixlore.dev> <87957.patch.05714b0165d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87957#discussion_r532155891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/m4b-tool/default.nix b/pkgs/tools/audio/m4b-tool/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  # By default m4b-tool will try to use the lbfdk_aac encoder (which cannot
> +  # be built by default with ffmpeg due to licensing) but will fall back to
> +  # ffmpeg's own aac encoder and issue a warning about the resulting audio
> +  # quality. To silence this warning override ffmpeg with fdk-enabled ffmpeg
> +  # e.g. ffmpeg-full.override { fdkaacExtlib = true; nonfreeLicensing = true; }
> +  ffmpeg,
> +

```suggestion
```
