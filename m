From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.wolframclient: init at 1.1.2
Date: Thu, 02 Apr 2020 08:18:30 +0000
Message-ID: <83892.c607694612@nixpkgs.nixlore.dev>
In-Reply-To: <83892@nixpkgs.nixlore.dev>
References: <83892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83892#issuecomment-607694612
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well then, I guess you could say that for every new pure Python package ever added to NixOS :). Overlays could be used to make that command even simpler as `nix-shell -p python3-wolframclient-env`... I'm just interested in _sharing_ this with the NixOS community while I take myself the full responsibility of maintaining it.

Note that the package seems active with a broad set of users and it is developed officially by the Wolfram developers team.
