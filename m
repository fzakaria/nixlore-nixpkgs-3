From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qscintilla: enable for python3
Date: Tue, 29 Jan 2019 22:14:40 +0000
Message-ID: <54834.rc252040550@nixpkgs.nixlore.dev>
In-Reply-To: <54834.rc252038572@nixpkgs.nixlore.dev>
References: <54834@nixpkgs.nixlore.dev> <54834.rc252038572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54834#discussion_r252040550
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qscintilla-qt5/default.nix b/pkgs/development/python-modules/qscintilla-qt5/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +      --qsci-sipdir=$out/share/sip/PyQt5
> +  '';
> +
> +  meta = with pkgs.lib; {
> +    description = "A Python binding to QScintilla, Qt based text editing control";
> +    license = licenses.lgpl21Plus;
> +    maintainers = with maintainers; [ lsix ];
> +    platforms = platforms.unix;

I re-used what was already present in `pkgs/development/python-modules/qscintilla/default.nix`. I can leave it unspecified.
