From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 3proxy: init at 0.8.13
Date: Tue, 27 Aug 2019 07:57:44 +0000
Message-ID: <67507.rc317942167@nixpkgs.nixlore.dev>
In-Reply-To: <67507.rc317941539@nixpkgs.nixlore.dev>
References: <67507@nixpkgs.nixlore.dev> <67507.rc317941539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67507#discussion_r317942167
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/3proxy/default.nix b/pkgs/applications/networking/3proxy/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "3proxy";
> +    rev = version;
> +    sha256 = "1k5rqldiyakhwhplazlhswkgy3psdkpxhn85605ncwaqx49qy8vk";
> +  };
> +
> +  makeFlags = [
> +    "INSTALL=${coreutils}/bin/install"
> +    "DESTDIR=$(out)"

even if it is necessary should `placeholder out` be used?
