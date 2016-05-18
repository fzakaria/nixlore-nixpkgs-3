From: "boobiesinc" <boobiesinc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox: `enableExtensionPack = false` and it is still being downloaded
Date: Wed, 18 May 2016 07:53:09 +0000
Message-ID: <15509.c219952490@nixpkgs.nixlore.dev>
In-Reply-To: <15509@nixpkgs.nixlore.dev>
References: <15509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15509#issuecomment-219952490
X-GitHub-Login: boobiesinc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

whoops! I fail in my thinking!
the .iso is not the extpack! (which is clear from the code I linked)
this is the .iso https://github.com/NixOS/nixpkgs/blob/4f5e4ad69c9a4dfb42ebe5ee42d13fa6b5312530/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix#L14

the issue is invalid!

EDIT: Now, that being said, maybe the ext-pack is still being downloaded(when I install virtualbox, not guest additions!) BUT I don't know enough about how that code works to deduce that, so, if that is true, a new github issue will be created at the time this is realized verified!
