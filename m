From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bringing up aarch64 target
Date: Sun, 06 Mar 2016 13:25:41 +0000
Message-ID: <13042.c192888359@nixpkgs.nixlore.dev>
In-Reply-To: <13042@nixpkgs.nixlore.dev>
References: <13042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13042#issuecomment-192888359
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to figure this out as well, partly with the help of @cleverca22. However I haven't used cross-build-tools in NixOS before and keep hitting walls. From the commits on https://github.com/dezgeg/nixpkgs/commits/pr-bootstrap-tools-cross it seems you solved quite a few issues already.

At the moment I have Nix on Debian on a rpi3, but since it is running Debian armv7l it is unfortunately not yet aarch64. Building a system (`nix-build -A system nixos/default.nix`) on rpi3 also results in a internal compiler error when it is building gettext.

To get up to speed, what exact command-line did you use to build and on what machine?

Also, what are the steps to get things up and running on an aarch64 system?
