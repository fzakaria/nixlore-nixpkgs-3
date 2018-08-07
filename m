From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rclone-browser: init at 1.2
Date: Tue, 07 Aug 2018 06:07:52 +0000
Message-ID: <44589.rc208107830@nixpkgs.nixlore.dev>
In-Reply-To: <44589.patch.8ad8524e2e9e@nixpkgs.nixlore.dev>
References: <44589@nixpkgs.nixlore.dev> <44589.patch.8ad8524e2e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44589#discussion_r208107830
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rclone/browser.nix b/pkgs/applications/networking/sync/rclone/browser.nix
> @@ -0,0 +1,20 @@
> [...]
> +    sha256 = "1ldradd5c606mfkh46y4mhcvf9kbjhamw0gahksp9w43h5dh3ir7";
> +  };
> +  buildInputs = [ qt5.qtbase cmake ];
> +  meta = with stdenv.lib; {
> +    description = "Graphical Frontend to Rclone written in Qt";
> +    homepage = https://github.com/mmozeiko/RcloneBrowser;
> +    license = licenses.unlicense;
> +    platforms = platforms.all;

Did you test on macOS?
