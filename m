From: "CarlosMChica" <CarlosMChica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't build nixos-unstable: ...user-environment/share/mime/packages' does not exist!
Date: Wed, 12 Sep 2018 06:38:01 +0000
Message-ID: <46162.c420529637@nixpkgs.nixlore.dev>
In-Reply-To: <46162@nixpkgs.nixlore.dev>
References: <46162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46162#issuecomment-420529637
X-GitHub-Login: CarlosMChica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm using nixos-unstable and run into this same issue. The fix doesn't seem to be available in master yet and therefore I can't apply it by upgrading my configuration.

I've also tried overriding the original module definition with a custom one, but I couldn't figure out how to do it. 

Also in the posts above people suggested applying a path to the original module, I suppose that implies maintaining a "custom" version of nixpkgs to which we can apply changes on top? 

I'm fairly new to nix, so please excuse me if the questions are silly. Thanks
