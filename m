From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rclone-browser: init at 1.2
Date: Tue, 11 Sep 2018 14:47:50 +0000
Message-ID: <44589.rc216697903@nixpkgs.nixlore.dev>
In-Reply-To: <44589.patch.8ad8524e2e9e@nixpkgs.nixlore.dev>
References: <44589@nixpkgs.nixlore.dev> <44589.patch.8ad8524e2e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44589#discussion_r216697903
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rclone/browser.nix b/pkgs/applications/networking/sync/rclone/browser.nix
> @@ -0,0 +1,21 @@
> [...]
> +  
> +  buildInputs = [ qt5.qtbase cmake ];
> +  meta = with stdenv.lib; {
> +    description = "Graphical Frontend to Rclone written in Qt";
> +    homepage = https://github.com/mmozeiko/RcloneBrowser;
> +    license = licenses.unlicense;
> +    platforms = platforms.linux;
> +  };

`maintainers` is missing
