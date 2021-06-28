From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] houdini: 17.5.327 -> 18.0.391
Date: Mon, 28 Jun 2021 19:10:05 +0000
Message-ID: <81113.c869948965@nixpkgs.nixlore.dev>
In-Reply-To: <81113@nixpkgs.nixlore.dev>
References: <81113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81113#issuecomment-869948965
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a working derivation for 18.5 now, but I'd like to merge this PR separately as it's a significant rework, and there is a slight regression - `sesinetd` must be started manually on 18.5.
