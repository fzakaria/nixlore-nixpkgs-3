From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add bisq
Date: Sat, 13 Mar 2021 15:41:16 +0000
Message-ID: <69807.c798529072@nixpkgs.nixlore.dev>
In-Reply-To: <69807@nixpkgs.nixlore.dev>
References: <69807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69807#issuecomment-798529072
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally got around to working on the Bisq package some more.

The `bisq-desktop` package in my NUR (https://nur.nix-community.org/repos/emmanuelrosa/) is based on @juaningan 's work. It uses a launcher script which runs a Tor instance in the background on a random port. Said Tor instance is killed once Bisq exits.

There's also a .desktop file, so it can be launched from a desktop environment, dmenu, etc.

Let me know how it works out for you all.
