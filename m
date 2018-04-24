From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kde_applications: 17.12.3 -> 18.04.0
Date: Tue, 24 Apr 2018 07:22:39 +0000
Message-ID: <39257.c383830101@nixpkgs.nixlore.dev>
In-Reply-To: <39257@nixpkgs.nixlore.dev>
References: <39257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39257#issuecomment-383830101
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bkchr `pkgs/applications/kde/default.nix` was still referencing `okteta.nix`.

I removed the import and created an alias to `okteta` in the `kdeApplications` attribute set.
Feel free to squash this commit if you want to.
