From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 28
Date: Wed, 01 Nov 2017 15:45:02 +0000
Message-ID: <30959.c341145862@nixpkgs.nixlore.dev>
In-Reply-To: <30959@nixpkgs.nixlore.dev>
References: <30959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30959#issuecomment-341145862
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got bad news for `nixos-unstable*` channels.

`-small` jobset [has succeeded](https://hydra.nixos.org/eval/1406520) hours ago, but apparently the channel script is stuck.  The big jobset is blocked by [one test](https://hydra.nixos.org/build/63190977) that seems impossible to start, even if I cancel and restart it.  /cc @edolstra

EDIT: `nixos-unstable` updated now and should be OK, whereas `-small` keeps stuck, paradoxically.
