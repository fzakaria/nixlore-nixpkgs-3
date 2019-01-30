From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qscintilla: enable for python3
Date: Wed, 30 Jan 2019 09:41:50 +0000
Message-ID: <54834.rc252179718@nixpkgs.nixlore.dev>
In-Reply-To: <54834.patch.6c2bb2a3d067@nixpkgs.nixlore.dev>
References: <54834@nixpkgs.nixlore.dev> <54834.patch.6c2bb2a3d067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54834#discussion_r252179718
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qscintilla-qt5/default.nix b/pkgs/development/python-modules/qscintilla-qt5/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      --qsci-sipdir=$out/share/sip/PyQt5
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Python binding to QScintilla, Qt based text editing control";
> +    license = licenses.lgpl21Plus;
> +    maintainers = with maintainers; [ lsix ];
> +  };

A homepage would be nice.
