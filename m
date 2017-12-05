From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 2.3.2 -> 2.3.3
Date: Tue, 05 Dec 2017 21:41:44 +0000
Message-ID: <32323.c349450850@nixpkgs.nixlore.dev>
In-Reply-To: <32323@nixpkgs.nixlore.dev>
References: <32323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32323#issuecomment-349450850
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@caugner one other thing to consider is that this _could_ build on macOS previously (if someone fixed the `qtkeychain` derivation, which claims to support macOS), but if `withGnomeKeyring` is enabled by default I don't think there's any chance that it will.
