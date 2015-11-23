From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtox on master missing 99% of in-application icons
Date: Mon, 23 Nov 2015 14:13:51 +0000
Message-ID: <8648.c158942164@nixpkgs.nixlore.dev>
In-Reply-To: <8648@nixpkgs.nixlore.dev>
References: <8648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8648#issuecomment-158942164
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Icons are typically picked up from XDG dirs which typically means that also some `~/.foo` locations are searched, for example. Wrapping the executables with correct icon path is _the nix solution_ (meaning some work per package).
