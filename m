From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Fix AArch64 build
Date: Fri, 28 Feb 2020 18:05:34 +0000
Message-ID: <81211.c592654236@nixpkgs.nixlore.dev>
In-Reply-To: <81211@nixpkgs.nixlore.dev>
References: <81211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81211#issuecomment-592654236
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking more into it, and sure, [esr didn't build, patches didn't apply](https://hydra.nixos.org/build/112189319). My assumptions seemed true, though they were not right that I should have just left that hanging behind.
