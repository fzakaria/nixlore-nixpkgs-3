From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qlandkartegt: init at 1.8.1
Date: Thu, 08 Aug 2019 20:06:42 +0000
Message-ID: <66337.rc312220011@nixpkgs.nixlore.dev>
In-Reply-To: <66337.rc312211150@nixpkgs.nixlore.dev>
References: <66337@nixpkgs.nixlore.dev> <66337.rc312211150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66337#discussion_r312220011
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qlandkartegt/default.nix b/pkgs/applications/misc/qlandkartegt/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://bitbucket.org/maproom/qlandkarte-gt/downloads/${name}.tar.gz";
> +    sha256 = "1rwv5ar5jv15g1cc6pp0lk69q3ip10pjazsh3ds2ggaciymha1ly";
> +  };
> +
> +  patches = [
> +    ./fix-gps_read.patch

Yes, absolutely.
