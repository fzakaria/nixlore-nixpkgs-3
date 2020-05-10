From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Specify /bin/sh shell when running a bourne shell script as the user
Date: Sun, 10 May 2020 11:37:26 +0000
Message-ID: <87414.c626314428@nixpkgs.nixlore.dev>
In-Reply-To: <87414@nixpkgs.nixlore.dev>
References: <87414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87414#issuecomment-626314428
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Defining the shell makes a lot of sense, but i would prefer explicitly pointing to a specific shell instead of assuming `/bin/sh`. Can you make it like `--shell ${shellpackage-that-is-used-everywhere-already}/bin/sh`?
