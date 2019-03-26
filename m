From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.hex: 0.17.1 -> 0.20.1
Date: Tue, 26 Mar 2019 09:24:26 +0000
Message-ID: <58343.c476540261@nixpkgs.nixlore.dev>
In-Reply-To: <58343@nixpkgs.nixlore.dev>
References: <58343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58343#issuecomment-476540261
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericbmerritt for some reason i did not get sha mismatch when trying it out (that how i usually get the actual one :) ). i did update it using `nix-shell -p nix-prefetch-github --run 'nix-prefetch-github --rev 9fa9de6a54f8c0c712d656638a305da9291f2326 hexpm hex'`, but not sure why it did not complain about wrong sha?
