From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kjv: init at unstable-2018-12-25
Date: Thu, 11 Jul 2019 22:19:18 +0000
Message-ID: <64565.rc302764321@nixpkgs.nixlore.dev>
In-Reply-To: <64565.rc302726796@nixpkgs.nixlore.dev>
References: <64565@nixpkgs.nixlore.dev> <64565.rc302726796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64565#discussion_r302764321
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kjv/default.nix b/pkgs/applications/misc/kjv/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "The Bible, King James Version";
> +    homepage = "https://github.com/LukeSmithxyz/${name}";

still seems quite removed from the convenience and explicitness of a url located with the other meta information.

I'm not saying one is strictly better, I have a personal leaning toward to a raw url or string.
