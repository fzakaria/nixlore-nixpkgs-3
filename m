From: "OpenSourceAnarchist" <OpenSourceAnarchist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt "clear linux" patches?
Date: Wed, 03 Jul 2019 19:43:13 +0000
Message-ID: <63708.c508230294@nixpkgs.nixlore.dev>
In-Reply-To: <63708@nixpkgs.nixlore.dev>
References: <63708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63708#issuecomment-508230294
X-GitHub-Login: OpenSourceAnarchist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unfortunate that LTO (and even -O3) breaks so many packages. It _shouldn't_ by design, but projects like these help upstream find bugs so less workarounds are needed in the future.

I'll be willing to test and contribute bug reports to any "NixLTO" efforts :laughing:. I'm still learning Nix and NixOS in general, but if this gets any traction I'll switch over to NixOS full-time and contribute workarounds through overlays that I find. Definitely could convince some GentooLTO folks to try out NixOS too for this project.

In fact, testing packages for build failures would be way easier with NixOS compared to Gentoo!
