From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb-compat: 0.1.5 -> 0.1.7 && change libusb source to GitHub
Date: Mon, 15 Oct 2018 06:33:45 +0000
Message-ID: <48434.c429724459@nixpkgs.nixlore.dev>
In-Reply-To: <48434@nixpkgs.nixlore.dev>
References: <48434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48434#issuecomment-429724459
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, that's a whole lotta rebuilds, this should go to staging. I doubt ofborg can build this without timeouting

My understanding of what `@GrahamcOfBorg build libusb` does might not be correct, but I always thought that it only builds all dependencies of `libusb`, not those depending on `libusb`. That shouldn't be too much, right?
I'm guessing that Hydra will have a hard time rebuilding 501+ packages.
