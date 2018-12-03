From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable hasn't updated for 2 weeks
Date: Mon, 03 Dec 2018 09:55:13 +0000
Message-ID: <49384.c443651620@nixpkgs.nixlore.dev>
In-Reply-To: <49384@nixpkgs.nixlore.dev>
References: <49384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49384#issuecomment-443651620
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last 8 builds on **nixos:release-18.09:tested** failed again with "error: timed out waiting for the VM to connect".

Mostly installer tasks and "nixos.tests.gnome3.x86_64-linux".

Latest: https://hydra.nixos.org/build/85309024#tabs-constituents

Last successful nixos-unstable update was 15 days ago.

Could it have the same reason?
