From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pykde4: init at 4.14.3
Date: Mon, 30 Oct 2017 19:04:21 +0000
Message-ID: <30985.rc147803865@nixpkgs.nixlore.dev>
In-Reply-To: <30985@nixpkgs.nixlore.dev>
References: <30985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30985#discussion_r147803865
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/kde-4.14/kdebindings/pykde4.nix b/pkgs/desktops/kde-4.14/kdebindings/pykde4.nix
> @@ -0,0 +1,35 @@
> +{ kde, kdelibs, pythonPackages, kdepimlibs, shared_desktop_ontologies,

Python bindings are just Python libraries and so should therefore be called from `python-packages.nix`, with the expression also living in `python-modules`.
