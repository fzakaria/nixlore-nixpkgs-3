From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cleanup pkgs/top-level/python-packages.nix
Date: Fri, 14 Jul 2017 13:48:21 +0000
Message-ID: <27379.c315363884@nixpkgs.nixlore.dev>
In-Reply-To: <27379@nixpkgs.nixlore.dev>
References: <27379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27379#issuecomment-315363884
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizzup just don't pass in `pkgs` or `pythonPackages` but use individual packages as function parameters.
