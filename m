From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion due to `lib/modules.nix` changes
Date: Wed, 08 Apr 2015 20:14:47 +0000
Message-ID: <7250.c91022983@nixpkgs.nixlore.dev>
In-Reply-To: <7250@nixpkgs.nixlore.dev>
References: <7250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7250#issuecomment-91022983
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have checked that this works in a VM that is not using the amazon linux configurations. Looks like that will need to be updated before this stuff will build.

Moving things, removing the modulePath parts and changing some other stuff gets it to work just fine. Closing this.
