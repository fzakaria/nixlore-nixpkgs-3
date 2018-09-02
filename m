From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Sun, 02 Sep 2018 03:29:53 +0000
Message-ID: <39329.c417902346@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-417902346
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra other than `stateVersion` what can be used **now** to prevent breakage from this change?

Though, maybe in the end there are no risks? Would the system collect the currently booted configuration? There should be references still existing keeping it alive, right? Still annoying to have a broken boot though.
