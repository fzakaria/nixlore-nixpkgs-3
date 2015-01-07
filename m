From: "lfont" <lfont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: all-packages.nix has an invalid kde declaration. Broke nix-env -qa.
Date: Wed, 07 Jan 2015 11:46:15 +0000
Message-ID: <5589.c69011710@nixpkgs.nixlore.dev>
In-Reply-To: <5589@nixpkgs.nixlore.dev>
References: <5589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5589#issuecomment-69011710
X-GitHub-Login: lfont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum, I'm sorry but this is not a bug.
I used a stupid _packageOverrides_ in my _~/.nixpkgs/config.nix_ that broke the kde definition.
