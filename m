From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using connman with iwd is impossible due to incorrect assertion
Date: Sat, 23 Feb 2019 07:01:11 +0000
Message-ID: <56125.c466623735@nixpkgs.nixlore.dev>
In-Reply-To: <56125@nixpkgs.nixlore.dev>
References: <56125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56125#issuecomment-466623735
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone ends up putting together the needed bits, please share (probably as a PR)!

Ive kludged network-manager into using iwd (kludge is needed for similar assertion and to not run iwd standalone, IIRC) but I'm keen to give connman a try :).
