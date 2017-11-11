From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beep: can not open device
Date: Sat, 11 Nov 2017 19:19:39 +0000
Message-ID: <31112.c343687791@nixpkgs.nixlore.dev>
In-Reply-To: <31112@nixpkgs.nixlore.dev>
References: <31112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31112#issuecomment-343687791
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproducible in the lastest `nixos-unstable`, even after `modprobe pcspkr` `sudo beep` doesn't produce any sound. Not sure how much of that is NixOS-related, though, as it ships a relatively unpatched kernel.
