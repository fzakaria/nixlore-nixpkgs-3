From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust rls 1.41 does not build on Darwin
Date: Mon, 24 Feb 2020 19:33:26 +0000
Message-ID: <80915.c590509249@nixpkgs.nixlore.dev>
In-Reply-To: <80915@nixpkgs.nixlore.dev>
References: <80915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80915#issuecomment-590509249
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should already be fixed, per my PR: https://github.com/NixOS/nixpkgs/pull/80602. If you switch to a recent `nixos-unstable`, `nixkpgs-unstable`, or `nixos-20.03`, this will have been fixed. If you're still on `nixos-19.09`, you can either run that overlay until you update to 20.03, or get `rls` from one of the previously listed channels.

If any of that is a problem for you, let me know and I'll see about backporting to 19.09 as well.

EDIT: This might be useful to you: https://nixos.wiki/wiki/FAQ#How_can_I_install_a_package_from_unstable_while_remaining_on_the_stable_channel.3F
