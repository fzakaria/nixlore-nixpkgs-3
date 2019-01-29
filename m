From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qscintilla: enable for python3
Date: Tue, 29 Jan 2019 10:18:37 +0000
Message-ID: <54834.rc251770399@nixpkgs.nixlore.dev>
In-Reply-To: <54834.rc251724459@nixpkgs.nixlore.dev>
References: <54834@nixpkgs.nixlore.dev> <54834.rc251724459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54834#discussion_r251770399
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qscintilla/py3.nix b/pkgs/development/python-modules/qscintilla/py3.nix
> @@ -0,0 +1,34 @@
> [...]
> +      --pyqt-sipdir=${pyqt5}/share/sip/PyQt5 \
> +      --qsci-sipdir=$out/share/sip/PyQt5
> +  '';
> +
> +  meta = with pkgs.lib; {
> +    description = "A Python binding to QScintilla, Qt based text editing control";
> +    license = licenses.lgpl21Plus;
> +    maintainers = with maintainers; [ danbst ];

Indeed.

I propagated the value of the current maintainer of the python2 only version. I’ll add myself shortly.
