From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Support fetching docker images from V2 registries
Date: Wed, 10 Jan 2018 19:24:59 +0000
Message-ID: <32248.c356709199@nixpkgs.nixlore.dev>
In-Reply-To: <32248@nixpkgs.nixlore.dev>
References: <32248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32248#issuecomment-356709199
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti `hocker-1.0.4` addresses your concerns (it uses `nix-paths`). As part of merging `master` into my branch and resolving the conflict in `configuration-common.nix` I removed the `hocker` override that wrapped the executables with the output from the `nix` package.
