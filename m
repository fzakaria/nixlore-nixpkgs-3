From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox nixos guest missing 3D acceleration
Date: Mon, 27 Mar 2017 09:42:44 +0000
Message-ID: <18457.c289404631@nixpkgs.nixlore.dev>
In-Reply-To: <18457@nixpkgs.nixlore.dev>
References: <18457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18457#issuecomment-289404631
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, setting `videoDrivers = [ "virtualbox" ];` on the guest nixos config is supposed to do all this automatically.  Now I see this setting is even done by `virtualisation.virtualbox.guest.x11 = true;`   If this doesn't work, it's a bug somewhere in the implementation.  (I've never tested this myself.)
