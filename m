From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qlandkartegt: init at 1.8.1
Date: Fri, 09 Aug 2019 11:14:56 +0000
Message-ID: <66337.rc312434091@nixpkgs.nixlore.dev>
In-Reply-To: <66337.rc312429940@nixpkgs.nixlore.dev>
References: <66337@nixpkgs.nixlore.dev> <66337.rc312429940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66337#discussion_r312434091
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qlandkartegt/garmindev.nix b/pkgs/applications/misc/qlandkartegt/garmindev.nix
> @@ -0,0 +1,25 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://www.qlandkarte.org/;
> +    description = "Garmin Device Drivers for QlandkarteGT";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ sikmir ];
> +    platforms = with platforms; linux;

Fixed.
