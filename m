From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Thu, 24 Apr 2014 16:45:50 +0000
Message-ID: <247.c41303428@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-41303428
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga pkgconfig is basically used by all packages of nixpkgs, do you want the responsibility to break everything? :P I'd start with a pkgconfig_24 = ..../0.24.nix; first, and see that it works. There's no hurry in updating it for all the packages.
