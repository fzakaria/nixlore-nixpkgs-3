From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DockerTools only supports registry API v1, hub.docker.com hasn't supported v1 in over a year
Date: Sat, 14 Jan 2017 15:00:52 +0000
Message-ID: <21651.c272629435@nixpkgs.nixlore.dev>
In-Reply-To: <21651@nixpkgs.nixlore.dev>
References: <21651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21651#issuecomment-272629435
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently tried to download an image from the docker hub via nix, that failed. I think we should remove all broken tools. Note that the generation of `.tar.gz` files that can be loaded into docker with `docker load` still works and is quite useful.
