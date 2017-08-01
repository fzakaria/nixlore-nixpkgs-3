From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] masterpdfeditor: init at 4.2.70
Date: Tue, 01 Aug 2017 16:31:16 +0000
Message-ID: <27790.c319424513@nixpkgs.nixlore.dev>
In-Reply-To: <27790@nixpkgs.nixlore.dev>
References: <27790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27790#issuecomment-319424513
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai Qt applications cannot be run from the store anymore, but need to be installed to a profile or ran from a `nix-shell`. Testing it from a profile (e.g. `nix-env -iA masterpdfeditor`) is the right approach. I quickly installed and ran it.
