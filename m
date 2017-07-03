From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-mac causes `nix-store --optimise` to fail
Date: Mon, 03 Jul 2017 14:13:27 +0000
Message-ID: <25819.c312656383@nixpkgs.nixlore.dev>
In-Reply-To: <25819@nixpkgs.nixlore.dev>
References: <25819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25819#issuecomment-312656383
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh. That's really disappointing. I guess the fix is to not try to optimize files with that name in a directory of that name, when the OS is MacOS. :-/

Is it possible for someone to actually-move an issue, or do I just close this one and reference it from a nix issue?
