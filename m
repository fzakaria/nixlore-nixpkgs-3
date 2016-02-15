From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox/unfree ATI drivers: Segementation fault
Date: Mon, 15 Feb 2016 10:50:43 +0000
Message-ID: <12893.c184164567@nixpkgs.nixlore.dev>
In-Reply-To: <12893@nixpkgs.nixlore.dev>
References: <12893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12893#issuecomment-184164567
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried with your `configuration.nix` and it's no go. However, I've also noticed that I seem to no longer have direct rendering (nor in the `glxinfo` above) - I thought we got all that fixed and merged into unstable? The card is a R9 270, and should be supported by `ati_unfree`.
