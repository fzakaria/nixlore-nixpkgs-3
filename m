From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: base-noprelude needs to track the version of base
Date: Fri, 04 May 2018 09:19:18 +0000
Message-ID: <39741.c386547128@nixpkgs.nixlore.dev>
In-Reply-To: <39741@nixpkgs.nixlore.dev>
References: <39741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39741#issuecomment-386547128
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll be honest, I have taken a look at how `hackage2nix` works before opening this issue and especially at the `extra-packages` part of its config, but I couldn’t figure out how it works (i.e. I was comparing the versions listed there with the underscored packages in `hackage-packages.nix` and found almost no correlation :/).
But if you are saying that all that needs to be done is adding them there, I can definitely do this.
