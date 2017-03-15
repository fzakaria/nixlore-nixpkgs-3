From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: tests: firefox: make more comprehensive
Date: Wed, 15 Mar 2017 16:00:50 +0000
Message-ID: <23924.c286789196@nixpkgs.nixlore.dev>
In-Reply-To: <23924@nixpkgs.nixlore.dev>
References: <23924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23924#issuecomment-286789196
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Certainly :+1: for the xterm change to unblock channel for now.

It would be nice if we could somehow detect the process dying instead of blocking on `waitForWindow` indefinitely, but I consider that future work.

The space key is meant to test scrolling, or am I missing something?  It seems this small page is likely to fit into the window.
