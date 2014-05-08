From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchurl: add code to clean changing stuff from patches
Date: Thu, 08 May 2014 13:32:28 +0000
Message-ID: <2570.c42549763@nixpkgs.nixlore.dev>
In-Reply-To: <2570@nixpkgs.nixlore.dev>
References: <2570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2570#issuecomment-42549763
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See c8df88885891bdb6d1f207cf203e4b0af48d5486 which adds the necessary hook to fetchurl.

(BTW, the principle of least surprise argues _against_ doing this in fetchurl: I would be very suprised if fetchurl magically rewrote my files.)
