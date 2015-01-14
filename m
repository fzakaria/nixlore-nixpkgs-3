From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install ghc-7.8.4 on Mac Os : Yosemite
Date: Wed, 14 Jan 2015 18:06:29 +0000
Message-ID: <5768.c69961716@nixpkgs.nixlore.dev>
In-Reply-To: <5768@nixpkgs.nixlore.dev>
References: <5768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5768#issuecomment-69961716
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have the command-line SDK installed? Both mainline nixpkgs and joelteon/master rely on that being installed for darwin. There's a whole other branch of work ongoing to make it fully self-contained, but I don't recommend using that yet.
