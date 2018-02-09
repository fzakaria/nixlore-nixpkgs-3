From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init libdmg-hfsplus, use instead of xpwn to fix Linux xcode extraction
Date: Fri, 09 Feb 2018 12:46:46 +0000
Message-ID: <34503.c364424565@nixpkgs.nixlore.dev>
In-Reply-To: <34503@nixpkgs.nixlore.dev>
References: <34503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34503#issuecomment-364424565
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mistakenly believed these were part of Darwin stdenv, but that appears to not be the case. Phew :).

Hmm I suppose I can't ask Borg to test extraction on Darwin since it'll need the xcode dmg (non-free, and must be manually acquired). Boo. :)
