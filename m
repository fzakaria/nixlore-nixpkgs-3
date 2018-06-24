From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generalize dockerTools to other container platforms
Date: Sun, 24 Jun 2018 13:51:04 +0000
Message-ID: <20238.c399758200@nixpkgs.nixlore.dev>
In-Reply-To: <20238@nixpkgs.nixlore.dev>
References: <20238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20238#issuecomment-399758200
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is the [container workgroup](https://nixos.wiki/wiki/Workgroup:Container) now, rkt has been deprecated in favor of `OCI` images, docker supports `OCI` images as well.

The next step would be to convert `dockerTools` to produce `OCI` images.
