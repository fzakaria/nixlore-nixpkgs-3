From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: busybox installs all applets as symlinks by default
Date: Thu, 19 Nov 2015 10:52:01 +0000
Message-ID: <10716.c158021240@nixpkgs.nixlore.dev>
In-Reply-To: <10716@nixpkgs.nixlore.dev>
References: <10716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10716#issuecomment-158021240
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so even with a low priority, if i nix-env busybox, i also have to nix-env coreutils to fix things, a seperate derivation would probably work better
