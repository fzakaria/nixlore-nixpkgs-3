From: "xvello" <xvello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluedevil: make bluez-qt a propagatedBuildInputs
Date: Sat, 27 Jul 2019 15:28:00 +0000
Message-ID: <65440.c515692388@nixpkgs.nixlore.dev>
In-Reply-To: <65440@nixpkgs.nixlore.dev>
References: <65440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65440#issuecomment-515692388
X-GitHub-Login: xvello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot, would it make sense to [patch plasma5.nix](https://github.com/NixOS/nixpkgs/blob/f9b3cf8a4ef65149a5f766cd72474e5fe45aecc8/nixos/modules/services/x11/desktop-managers/plasma5.nix#L181) then to get bluez-qt installed if bluetooth is enabled?
