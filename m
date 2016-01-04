From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg package set does not allow proper overriding of its elements
Date: Mon, 04 Jan 2016 14:46:44 +0000
Message-ID: <11944.c168695735@nixpkgs.nixlore.dev>
In-Reply-To: <11944@nixpkgs.nixlore.dev>
References: <11944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11944#issuecomment-168695735
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat @nbp  i would appreciate a hint on how to override certain thinks at all.

In my case, i successfully patched pkgs.xkeyboard_config, but still have a reference to the pre-override xkeyboardconfig in x11/xorg/overrides.nix:184 that does not get updated but i need this to be updated as well.
