From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Sun, 17 May 2020 12:29:49 +0000
Message-ID: <87887.rc426255925@nixpkgs.nixlore.dev>
In-Reply-To: <87887@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#discussion_r426255925
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/otpgen/default.nix b/pkgs/tools/security/otpgen/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "magiruuvelvet";
> +    repo = "OTPGen";
> +    rev = "v${version}";
> +    sha256 = "19nyr3gmfxak0zdzibs1pjcdaxyy8x7jvrhgi3bsg9jbgf1m6xsr";
> +  };
> +
> +  patches = [ ./core-cmake-cxx.patch ./cmakelists.patch ];

Could you add comment explaining what it does and where it came from to each patch?
