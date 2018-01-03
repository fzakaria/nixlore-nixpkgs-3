From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc: fix build by using buildDepends to match cabal file
Date: Wed, 03 Jan 2018 19:44:59 +0000
Message-ID: <33352.c355107606@nixpkgs.nixlore.dev>
In-Reply-To: <33352@nixpkgs.nixlore.dev>
References: <33352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33352#issuecomment-355107606
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems straightforward, especially given the link to upstream's cabal that we were incorrectly matching locally.  Don't mean to be impatient but given the breakage indicated by the rebuild numbers (those packages can't build until pandoc is fixed), don't want to have this sitting around without reason :).

LMK if there's anything I can do to help.  Thanks!
