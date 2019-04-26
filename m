From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd: init at 0.5.0
Date: Fri, 26 Apr 2019 19:08:50 +0000
Message-ID: <60241.rc279071151@nixpkgs.nixlore.dev>
In-Reply-To: <60241.rc278808946@nixpkgs.nixlore.dev>
References: <60241@nixpkgs.nixlore.dev> <60241.rc278808946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60241#discussion_r279071151
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sd/default.nix b/pkgs/tools/text/sd/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner =  "chmln";
> +    repo =  pname;
> +    rev = version;
> +    sha256 =  "1y44qizciir75d1srwm1mlskhflab2b6153d19vblw410in82f5d";
> +  };
> +
> +  cargoSha256 = "1gls68lw8a2c3gsav70l2wasrgav68q5w1nf50jsrbqq9kb4i7nb";

Hmm, yeah it does work now. I wonder what I had changed.
