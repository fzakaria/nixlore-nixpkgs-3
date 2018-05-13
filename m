From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty doesn't work when installed via nix-env but works if installed via configuration.nix
Date: Sun, 13 May 2018 18:11:19 +0000
Message-ID: <40448.c388645326@nixpkgs.nixlore.dev>
In-Reply-To: <40448@nixpkgs.nixlore.dev>
References: <40448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40448#issuecomment-388645326
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is from #38991. Can you try installing via ```nix-env -iA nixos.kitty``` to verify that works?
