From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.enableIPv6 is broken
Date: Mon, 02 Nov 2020 18:35:42 +0000
Message-ID: <87802.c720651113@nixpkgs.nixlore.dev>
In-Reply-To: <87802@nixpkgs.nixlore.dev>
References: <87802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87802#issuecomment-720651113
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin so https://github.com/NixOS/nixpkgs/pull/101249#issuecomment-720249043 isn't true?

@Luis-Hebendanz, can you verify that PR fixes your issue then, without disabling the whole stack in kernel (which also requires a reboot on every change)
