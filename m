From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: usb_modeswitch-data and udev rules missing
Date: Thu, 24 Mar 2016 00:37:57 +0000
Message-ID: <11647.c200597681@nixpkgs.nixlore.dev>
In-Reply-To: <11647@nixpkgs.nixlore.dev>
References: <11647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11647#issuecomment-200597681
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I create pull request with udev rules for modems https://github.com/NixOS/nixpkgs/pull/14133.
But there is one issue there, I have no idea how to expose udev rules from a package.

Do I need to create some system glue/system service/system module in nixos to do that? Or there is a way to expose those rules from a package level?
