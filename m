From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.enableIPv6 is broken
Date: Mon, 02 Nov 2020 15:06:43 +0000
Message-ID: <87802.c720528282@nixpkgs.nixlore.dev>
In-Reply-To: <87802@nixpkgs.nixlore.dev>
References: <87802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87802#issuecomment-720528282
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin Wait wait, I don't understand. What's the point of https://github.com/NixOS/nixpkgs/pull/101249, if we just ask people to disable IPv6 in their kernel (what `boot.kernelParams` does)?
