From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.pullImage: use skopeo to pull the image
Date: Thu, 28 Sep 2017 20:39:42 +0000
Message-ID: <29302.c332957340@nixpkgs.nixlore.dev>
In-Reply-To: <29302@nixpkgs.nixlore.dev>
References: <29302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29302#issuecomment-332957340
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just running `nix-build -A nixos/tests/mesos.nix` should be enough now that mesos itself is fixed. I hope I'll get a bit more involved with this after the release, but don't really have time right now..
