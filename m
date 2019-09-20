From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmid: init at 0.6.8
Date: Fri, 20 Sep 2019 11:53:08 +0000
Message-ID: <69084.rc326593031@nixpkgs.nixlore.dev>
In-Reply-To: <69084.rc326561509@nixpkgs.nixlore.dev>
References: <69084@nixpkgs.nixlore.dev> <69084.rc326561509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69084#discussion_r326593031
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/osmid/default.nix b/pkgs/applications/audio/osmid/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "llloret";
> +    repo = "osmid";
> +    rev = "v${version}";
> +    sha256 = "1yl25abf343yvd49nfsgxsz7jf956zrsi5n4xyqb5ldlp2hifk15";
> +  };
> +
> +  buildInputs = [ cmake alsaLib libX11 ];

Thanks for your time! Fixed this one.
