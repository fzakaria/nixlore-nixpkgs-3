From: "jjwatt" <jjwatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dasm: init at 2.20.13
Date: Thu, 09 Apr 2020 02:17:09 +0000
Message-ID: <84739.rc405918233@nixpkgs.nixlore.dev>
In-Reply-To: <84739.rc405916494@nixpkgs.nixlore.dev>
References: <84739@nixpkgs.nixlore.dev> <84739.rc405916494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84739#discussion_r405918233
X-GitHub-Login: jjwatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dasm/default.nix b/pkgs/development/compilers/dasm/default.nix
> @@ -0,0 +1,33 @@
> +{stdenv, fetchFromGitHub}:

lol. Nope! bring it on :)

ahh. I just discovered `nixfmt`, too.
