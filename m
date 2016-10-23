From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build kernel-4.7.7
Date: Sun, 23 Oct 2016 08:35:35 +0000
Message-ID: <19698.c255576078@nixpkgs.nixlore.dev>
In-Reply-To: <19698@nixpkgs.nixlore.dev>
References: <19698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19698#issuecomment-255576078
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm, that makes perfect sense. Thanks for the analysis!

I've simply disabled grsecurity on my machine for now, as I still don't understand enough about nix to be able to really dig into this. I'll look forward to re-enabling again once this issue is sorted out. With any luck, the bug will be silly copy-pasta or something :)
