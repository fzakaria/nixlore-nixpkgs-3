From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lib/make-disk-image: performance regression since 16.03
Date: Wed, 11 Jan 2017 20:18:23 +0000
Message-ID: <20471.c271981970@nixpkgs.nixlore.dev>
In-Reply-To: <20471@nixpkgs.nixlore.dev>
References: <20471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20471#issuecomment-271981970
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build a NixOS image inside EC2 and it's miserable. We need to do something about this. Going to start poking around at minimizing (probably not to 0) the amount of VM time we need for it...
