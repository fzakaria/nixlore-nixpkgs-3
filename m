From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `~/.profile` never gets called
Date: Wed, 03 Dec 2014 02:38:48 +0000
Message-ID: <5200.c65344320@nixpkgs.nixlore.dev>
In-Reply-To: <5200@nixpkgs.nixlore.dev>
References: <5200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5200#issuecomment-65344320
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens 

> so you want 14.04 for your system and unstable for your nix-env? 

Yes that's it.

> That should work just fine if the channels are set up that way for your user and root. Doesn't it?

It work pretty fine now that I can define user env. This is pretty much the same kind of context as
when I used `nix` on top of Ubuntu (stable os + unstable pure pkg mgr).The need for env is merely
because I use the `nixpkgs` repository in stead of channels as a package source.  

@vcunat 

> You do EXPORT the defined variables in your ~/.profile, don't you?

Yes yes. For sure.

> It's normal that ~/.bash_\* are not in your home. When you create them, the will be used.

Yes I mentioned those only to make it clear that it couldn't be one of these that steals `.profile`'s
turn as a fallback env script.
