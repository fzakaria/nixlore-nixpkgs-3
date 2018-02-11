From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.i3ipc: init at 1.4.0
Date: Sun, 11 Feb 2018 20:30:29 +0000
Message-ID: <34835.c364785503@nixpkgs.nixlore.dev>
In-Reply-To: <34835@nixpkgs.nixlore.dev>
References: <34835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34835#issuecomment-364785503
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is indeed a process that is required for all packages. 

Aside from https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/update-python-libraries there is no automation for Python in Nixpkgs. There have been attempts, but because of various reasons there is no good solution for in Nixpkgs. For other projects `pypi2nix` may be a good solution though.
