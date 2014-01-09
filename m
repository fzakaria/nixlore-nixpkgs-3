From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding `xcodebuild` to stdenv on Darwin?
Date: Thu, 09 Jan 2014 18:14:53 +0000
Message-ID: <1183.c31960310@nixpkgs.nixlore.dev>
In-Reply-To: <1183@nixpkgs.nixlore.dev>
References: <1183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1183#issuecomment-31960310
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems quite a lot impurity already, so I suppose it won't make such a difference.

As nix usage grows on Macs, however, I think similar impurities will bite the users more frequently, until someone constructs a purer stdenv for Macs #874. But so far it doesn't seem to cause enough trouble for them to do it :-) Anyway, it probably isn't worse than other ways like homebrew/macports.
