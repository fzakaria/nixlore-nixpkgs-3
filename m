From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssrc: init at 1.33
Date: Wed, 21 Dec 2016 12:12:54 +0000
Message-ID: <21318.rc93427278@nixpkgs.nixlore.dev>
In-Reply-To: <21318.patch.f4d1b6f78138@nixpkgs.nixlore.dev>
References: <21318@nixpkgs.nixlore.dev> <21318.patch.f4d1b6f78138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21318#discussion_r93427278
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ssrc/default.nix b/pkgs/applications/audio/ssrc/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +    Sampling rates of 44.1kHz and 48kHz are popularly used, but the
> +    ratio between these two frequencies is 147:160, which are not
> +    small numbers. As a result, sampling rate conversion without
> +    degradation of sound quality requires filter with very large
> +    order, and it is difficult to have both quality and speed. This
> +    program quickly converts between these sampling frequencies
> +    without audible degradation.'';

Please put trailing `''` on the next line and intend the text by two spaces.
