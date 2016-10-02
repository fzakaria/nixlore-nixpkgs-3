From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plan9port build broken on non-nixos
Date: Sun, 02 Oct 2016 00:22:40 +0000
Message-ID: <19055.c250945948@nixpkgs.nixlore.dev>
In-Reply-To: <19055@nixpkgs.nixlore.dev>
References: <19055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19055#issuecomment-250945948
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is a new issue, it's possibly the freetype dependency I needed to add in https://github.com/NixOS/nixpkgs/commit/e852a8e8b609bcd2cce1747fb4d6645d4620504a#diff-4a837f76e3d9d56ba0aabaab7351ad6a to make fontsrv work properly.

Try reverting the references to _freetype_ in _builder.sh_ and _default.nix_ and see if that helps.
