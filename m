From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krop: init -> 0.5.0
Date: Mon, 25 Jun 2018 13:04:11 +0000
Message-ID: <42535.rc197787400@nixpkgs.nixlore.dev>
In-Reply-To: <42535.patch.6056c0672180@nixpkgs.nixlore.dev>
References: <42535@nixpkgs.nixlore.dev> <42535.patch.6056c0672180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42535#discussion_r197787400
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krop/default.nix b/pkgs/applications/graphics/krop/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    pyqt5
> +    pypdf2
> +    poppler-qt5
> +    libsForQt5.poppler
> +    ghostscript
> +  ];
> +
> +  doCheck = false;

Why do you disable tests?
