From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Simplenote: init at 1.0.6
Date: Fri, 11 Nov 2016 20:49:07 +0000
Message-ID: <20289.c260052198@nixpkgs.nixlore.dev>
In-Reply-To: <20289@nixpkgs.nixlore.dev>
References: <20289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20289#issuecomment-260052198
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears you are still using a (different) built version. You probably want to start by using `fetchFromGithub` to clone the repository but I'm not an electron expert so hopefully @TikhonJelvis or @ejlo can give you some hints about how to package electron apps. Election is already in nixpkgs however it that we have [one other package using it](https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/pkgs/applications/misc/nix-tour/default.nix) so hopefully that can help as a guide..
