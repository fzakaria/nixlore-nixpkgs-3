From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: init
Date: Tue, 19 Feb 2019 16:49:10 +0000
Message-ID: <55936.rc258130267@nixpkgs.nixlore.dev>
In-Reply-To: <55936.rc257538543@nixpkgs.nixlore.dev>
References: <55936@nixpkgs.nixlore.dev> <55936.rc257538543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55936#discussion_r258130267
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
> @@ -0,0 +1,219 @@
> [...]
> +        });
> +        default = {
> +          default = {
> +            location = location.default;
> +            host = streamHost.default;
> +            codec = codec.default;
> +            buffer = streamBuffer.default;
> +            sampleFormat = sampleFormat.default;

I wasn't able to figure this out on my own. Thanks!
