From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] signal-desktop: bumps for 19.03
Date: Wed, 22 May 2019 23:07:18 +0000
Message-ID: <61886.c495006983@nixpkgs.nixlore.dev>
In-Reply-To: <61886@nixpkgs.nixlore.dev>
References: <61886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61886#issuecomment-495006983
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos no worries. Thanks for maintaining :-)

I wasn't aware signal-desktop clients have an expiration date. Maybe we should add this in a comment in the derivation somewhere.

I added a nixos vm test in https://github.com/NixOS/nixpkgs/pull/61916, that does OCR on the "Link your phone to Signal Desktop" message

Assuming you already tested basic functionality on unstable and the vm test on 19.03 passed, I'd consider it highly unlikely this will break in other major ways. But whatever workflow works for you best :-)
