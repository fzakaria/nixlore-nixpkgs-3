From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom-STA failed to build on linux kernel > 4.9 & nixos 17.03
Date: Tue, 25 Jul 2017 21:07:22 +0000
Message-ID: <27607.c317872638@nixpkgs.nixlore.dev>
In-Reply-To: <27607@nixpkgs.nixlore.dev>
References: <27607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27607#issuecomment-317872638
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by backporting those two commits and testing build.
