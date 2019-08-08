From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qlandkartegt: init at 1.8.1
Date: Thu, 08 Aug 2019 21:31:07 +0000
Message-ID: <66337.rc312251944@nixpkgs.nixlore.dev>
In-Reply-To: <66337.rc312210359@nixpkgs.nixlore.dev>
References: <66337@nixpkgs.nixlore.dev> <66337.rc312210359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66337#discussion_r312251944
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qlandkartegt/51-garmin.rules b/pkgs/applications/misc/qlandkartegt/51-garmin.rules
> @@ -0,0 +1 @@
> +ATTR{idVendor}=="091e", ATTR{idProduct}=="0003", GROUP="uucp", MODE="660"

OK, removed.
