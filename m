From: "husnoo" <husnoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox nixos guest missing 3D acceleration
Date: Thu, 22 Dec 2016 08:54:23 +0000
Message-ID: <18457.c268750395@nixpkgs.nixlore.dev>
In-Reply-To: <18457@nixpkgs.nixlore.dev>
References: <18457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18457#issuecomment-268750395
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get it to work using the link you provided:

`LD_PRELOAD=/nix/store/jbyg9nzcg405qw8byjg5p35fnhkknivz-system-path/lib/VBoxOGL.so glxinfo | grep -i render`

Any ideas how to make this the default using my configuration.nix?

thanks!
