From: "jhhuh" <jhhuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yasr: init at 0.6.9
Date: Tue, 28 Feb 2017 09:48:20 +0000
Message-ID: <23188.rc103413871@nixpkgs.nixlore.dev>
In-Reply-To: <23188.rc103090750@nixpkgs.nixlore.dev>
References: <23188@nixpkgs.nixlore.dev> <23188.rc103090750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23188#discussion_r103413871
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/yasr/default.nix b/pkgs/applications/audio/yasr/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "yasr-${version}";
> +  
> +  version = "0.6.9";
> +  
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/yasr/files/yasr/0.6.9/yasr-0.6.9.tar.gz";

Yes, you're right.
