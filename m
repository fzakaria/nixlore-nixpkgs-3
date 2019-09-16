From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Minidlna: Allow more configuration options
Date: Mon, 16 Sep 2019 07:42:26 +0000
Message-ID: <57036.rc324540540@nixpkgs.nixlore.dev>
In-Reply-To: <57036.rc324517897@nixpkgs.nixlore.dev>
References: <57036@nixpkgs.nixlore.dev> <57036.rc324517897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57036#discussion_r324540540
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/minidlna.nix b/nixos/modules/services/networking/minidlna.nix
> @@ -36,6 +36,37 @@ in
> [...]
> +          to clients. The possible values are:
> +          - "." - standard container
> +          - "B" - "Browse Directory"
> +          - "M" - "Music"
> +          - "P" - "Pictures"
> +          - "V" - "Video"
> +          - Or, you can specify the ObjectID of your desired root container
> +            (eg. 1$F for Music/Playlists)ss

Looks like typos indeed.
