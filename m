From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stage-1: fix predictable interface names in initrd
Date: Sat, 08 Feb 2020 17:32:49 +0000
Message-ID: <79532.c583758618@nixpkgs.nixlore.dev>
In-Reply-To: <79532@nixpkgs.nixlore.dev>
References: <79532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79532#issuecomment-583758618
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested the backport to 19.09, everything worked like a charm after removing the workaround from my config.
My setup is a classic one where I log in to an interactive `cryptsetup-askpass` running in dropbear.

I can confirm that static IP configuration via cmdline arguments also still works.
