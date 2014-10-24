From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer graphical cd no more reproducible
Date: Fri, 24 Oct 2014 23:51:55 +0000
Message-ID: <4636.c60463390@nixpkgs.nixlore.dev>
In-Reply-To: <4636@nixpkgs.nixlore.dev>
References: <4636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4636#issuecomment-60463390
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because of modifications in my nixpkgs checkout, as @shlevy pointed out earlier. It's because pkgs gets copied in the iso to be used as channel: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/channel.nix
Closing, sorry for the noise.
