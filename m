From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] crystal: change all crystal programs to use buildCrystalPackage and update pkgs
Date: Sun, 12 Apr 2020 12:29:57 +0000
Message-ID: <83054.c612607095@nixpkgs.nixlore.dev>
In-Reply-To: <83054@nixpkgs.nixlore.dev>
References: <83054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83054#issuecomment-612607095
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback. I just made the build and install targets configurable, but otherwise this version is the same. I have `nixpkgs-fmt` running in a save hook, so that's the reason for all the noise.
