From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zramSwap.enable doesn't work with nixos-rebuild build-vm
Date: Mon, 18 May 2020 20:07:09 +0000
Message-ID: <86061.c630408159@nixpkgs.nixlore.dev>
In-Reply-To: <86061@nixpkgs.nixlore.dev>
References: <86061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86061#issuecomment-630408159
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens yes, in the case of my real configuration, I think it could be considered an error on my part.

I changed the title of the bug to refer just to the `nixos-rebuild build-vm` case, since I still don't know what causes zram to (reproducibly) not work in my vm configuration. Perhaps `build-vm` does something magical with the swap configuration?
