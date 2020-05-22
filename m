From: "Stabyourself" <Stabyourself@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nottetris2: init at 2.0
Date: Fri, 22 May 2020 14:32:52 +0000
Message-ID: <87028.rc429283058@nixpkgs.nixlore.dev>
In-Reply-To: <87028.rc429201266@nixpkgs.nixlore.dev>
References: <87028@nixpkgs.nixlore.dev> <87028.rc429201266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87028#discussion_r429283058
X-GitHub-Login: Stabyourself
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nottetris2/default.nix b/pkgs/games/nottetris2/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +in
> +
> +stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "Stabyourself";
> +    repo = pname;

Hi, yeah I'm the dev of the games. Back then I didn't really know/care much about open source standards, so everything's a bit home-baked, sorry about that.
I changed all the "Source" links on the website to go to github instead.
