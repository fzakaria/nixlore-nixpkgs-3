From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kpat: init at 19.12.0
Date: Wed, 18 Dec 2019 07:59:55 +0000
Message-ID: <75846.c566921000@nixpkgs.nixlore.dev>
In-Reply-To: <75846@nixpkgs.nixlore.dev>
References: <75846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75846#issuecomment-566921000
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what is this compiling? there's no src. lol

It's a KDE application: the source is defined in `pkgs/applications/kde/srcs/nix` and the build is done using a modified `mkDerivation`.
