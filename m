From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build error with hardware.bumblebee.driver = "nouveau";
Date: Mon, 20 Mar 2017 13:51:12 +0000
Message-ID: <23628.c287764588@nixpkgs.nixlore.dev>
In-Reply-To: <23628@nixpkgs.nixlore.dev>
References: <23628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23628#issuecomment-287764588
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can clean up symlinks in `/nix/var/nix/profiles` manually and then run `nix-collect-garbage` without `-d`; there's nothing better that I can remember off the top of my head.
