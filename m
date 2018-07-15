From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Sun, 15 Jul 2018 13:32:42 +0000
Message-ID: <41340.c405092367@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-405092367
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it's safe to turn on always as long as you either only use ld or all linkers you use support response files.

@Mistuke makes sense; two questions:

* Do you know if `gold` and `lld` support it?
* Do you know why they made this a compile-time option instead of a run-time one?
