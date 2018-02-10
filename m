From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox has broken U2F support
Date: Sat, 10 Feb 2018 06:32:45 +0000
Message-ID: <34747.c364630392@nixpkgs.nixlore.dev>
In-Reply-To: <34747@nixpkgs.nixlore.dev>
References: <34747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34747#issuecomment-364630392
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, on NixOS proper permissions can be achieved by setting `udev.packages = [ pkgs.libu2f-host ];`. I think there's a more obvious but functionally equivalent setting in 18.03, but regardless, I have the proper rules in place.
