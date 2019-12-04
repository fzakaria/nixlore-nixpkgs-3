From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: wrapped python packages don't propagate their PYTHONPATH
Date: Wed, 04 Dec 2019 16:05:02 +0000
Message-ID: <23676.c561712062@nixpkgs.nixlore.dev>
In-Reply-To: <23676@nixpkgs.nixlore.dev>
References: <23676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23676#issuecomment-561712062
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I need `subprocess` to inherit PYTHONPATH, is there a way to accomplish this (besides using `nix-shell`)? See https://github.com/NixOS/nixpkgs/pull/74091. I'm happy to patch every call to subprocess, but seems like anything I pass for the environment is clobbered.
