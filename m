From: "tyrion" <tyrion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GRUB silently generates wrong config (cryptsetup default is now LUKS2)
Date: Fri, 18 Oct 2019 13:37:14 +0000
Message-ID: <65375.c543750803@nixpkgs.nixlore.dev>
In-Reply-To: <65375@nixpkgs.nixlore.dev>
References: <65375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65375#issuecomment-543750803
X-GitHub-Login: tyrion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since we run a perl script to install grub at activation anyway, maybe a check could be added to warn about LUKS2 instances if enableCryptodisk is enabled? Ideally this would instead be fixed upstream but I don't know about that...

Having at least a warning would be awesome. I lost many hours trying to understand what was wrong here :(
