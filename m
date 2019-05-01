From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] photon: 1.0.7 -> 1.3.0
Date: Wed, 01 May 2019 21:06:31 +0000
Message-ID: <60640.r232755786@nixpkgs.nixlore.dev>
In-Reply-To: <60640@nixpkgs.nixlore.dev>
References: <60640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60640#pullrequestreview-232755786
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

please make that two commits:

 - pythonPackages.tld: init at 0.9.3
 - pythonPackages.photon: 1.0.7 -> 1.3.0

On the other hand, it might make sense to move `photon` to `all-packages.nix`, so `photon: 1.0.7 -> 1.3.0` (as it seems to be just an application)
