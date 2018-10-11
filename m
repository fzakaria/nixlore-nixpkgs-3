From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yojimbo: init at 1.1
Date: Thu, 11 Oct 2018 16:29:28 +0000
Message-ID: <48214.c429024000@nixpkgs.nixlore.dev>
In-Reply-To: <48214@nixpkgs.nixlore.dev>
References: <48214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48214#issuecomment-429024000
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You've force-pushed my fix-commit away. :smile_cat: If you don't add `callPackage` for this to `pkgs/top-level/all-packages.nix`, the expression won't get picked up.
