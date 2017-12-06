From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 2.3.2 -> 2.3.3
Date: Wed, 06 Dec 2017 21:10:04 +0000
Message-ID: <32323.c349775539@nixpkgs.nixlore.dev>
In-Reply-To: <32323@nixpkgs.nixlore.dev>
References: <32323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32323#issuecomment-349775539
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eqyiel I reckon it is better to separate the "add default `gnome-keyring` support" from the 2.3.3 update, so I have removed the `gnome-keyring` commit from the branch.

Out of curiosity, do you type in your Nextcloud password everytime you start it or does the `gnome-keyring` integration work flawlessly with your overlay?

@grahamc Anything left for me to do to have this PR (just the minor update) merged?
