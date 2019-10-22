From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclreadline: init at 2.3.8
Date: Tue, 22 Oct 2019 14:34:58 +0000
Message-ID: <66830.rc337555824@nixpkgs.nixlore.dev>
In-Reply-To: <66830.rc334274634@nixpkgs.nixlore.dev>
References: <66830@nixpkgs.nixlore.dev> <66830.rc334274634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66830#discussion_r337555824
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tclreadline/default.nix b/pkgs/development/interpreters/tclreadline/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  version = "2.3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "flightaware";
> +    repo = "tclreadline";
> +    rev = "v${version}";
> +    sha256 = "0ik2nr6c9icgmx98zn2vginc89l87xn2d9rmxqjgpqpyfmj14dc3";
> +  };

They merged your pr and made a point release. I'm going to update to that
