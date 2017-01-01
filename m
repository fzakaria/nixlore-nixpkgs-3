From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arbtt service: init
Date: Sun, 01 Jan 2017 17:44:38 +0000
Message-ID: <21570.rc94286910@nixpkgs.nixlore.dev>
In-Reply-To: <21570.patch.10e2d88f6c52@nixpkgs.nixlore.dev>
References: <21570@nixpkgs.nixlore.dev> <21570.patch.10e2d88f6c52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21570#discussion_r94286910
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/arbtt.nix b/nixos/modules/services/monitoring/arbtt.nix
> @@ -0,0 +1,63 @@
> [...]
> +      };
> +
> +      sampleRate = mkOption {
> +        type = types.int;
> +        default = 60;
> +        example = 120;
> +        description = ''
> +          The sampling frequency in seconds.

frequency -> interval.
