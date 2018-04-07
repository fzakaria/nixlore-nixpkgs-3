From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ewmh: init at 0.1.6
Date: Sat, 07 Apr 2018 05:34:00 +0000
Message-ID: <38532.c379433959@nixpkgs.nixlore.dev>
In-Reply-To: <38532@nixpkgs.nixlore.dev>
References: <38532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38532#issuecomment-379433959
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an application and should therefore be called directly from `all-packages.nix`, and not via `python-packages.nix`.
