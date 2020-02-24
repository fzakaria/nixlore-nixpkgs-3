From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cut-the-crap: init at 1.0.0
Date: Mon, 24 Feb 2020 14:07:19 +0000
Message-ID: <75794.rc383283513@nixpkgs.nixlore.dev>
In-Reply-To: <75794.rc383024625@nixpkgs.nixlore.dev>
References: <75794@nixpkgs.nixlore.dev> <75794.rc383024625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75794#discussion_r383283513
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/cut-the-crap/default.nix b/pkgs/applications/video/cut-the-crap/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +}:
> +(mkDerivation {
> +  pname = "cut-the-crap";
> +  version = "1.0.0";
> +  src = fetchgit {
> +    url = "https://github.com/jappeace/cut-the-crap";
> +    sha256 = "1z4s0zan421q4722k32p0n33bsh7di1m6pbbdzqi7j87lfd9i7nk";
> +    rev = "0ea8a0a0fd3e8d85f44337f13ef2445d22d1bf97";

I made this before that debian thing. I wouldn't know how to use tags, or do you just mean the same commit as that tag?
