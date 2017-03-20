From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build error with hardware.bumblebee.driver = "nouveau";
Date: Mon, 20 Mar 2017 13:41:31 +0000
Message-ID: <23628.c287761923@nixpkgs.nixlore.dev>
In-Reply-To: <23628@nixpkgs.nixlore.dev>
References: <23628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23628#issuecomment-287761923
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And for pinning you can do `nixos-rebuild build` -- it will generate a symlink which makes the generation stay while it exists.
