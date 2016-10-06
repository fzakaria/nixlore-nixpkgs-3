From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urxvtd service: init
Date: Thu, 06 Oct 2016 07:35:45 +0000
Message-ID: <19209.c251888575@nixpkgs.nixlore.dev>
In-Reply-To: <19209@nixpkgs.nixlore.dev>
References: <19209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19209#issuecomment-251888575
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option could be writing a desktop manager service (like for [xterm](https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/nixos/modules/services/x11/desktop-managers/xterm.nix)) which starts urxvtd and maybe open a first terminal window with urxvt.
