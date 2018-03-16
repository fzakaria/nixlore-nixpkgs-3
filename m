From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multiple applications with .desktop file not missing/provided
Date: Fri, 16 Mar 2018 00:00:32 +0000
Message-ID: <36953.c373560418@nixpkgs.nixlore.dev>
In-Reply-To: <36953@nixpkgs.nixlore.dev>
References: <36953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36953#issuecomment-373560418
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sadly is usually the case if a simple `make install` does not install the provided desktop files and the maintainer of the Nix package forgot to do it by hand. If you've got any other packages where the upstream desktop file is not being installed, feel free to list them here. I'll see what I can do.
