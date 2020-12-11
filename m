From: "jonas-schievink" <jonas-schievink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mono50 doesn't include msbuild
Date: Fri, 11 Dec 2020 19:43:17 +0000
Message-ID: <29817.c743390463@nixpkgs.nixlore.dev>
In-Reply-To: <29817@nixpkgs.nixlore.dev>
References: <29817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29817#issuecomment-743390463
X-GitHub-Login: jonas-schievink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/NixOS/nixpkgs/pull/66134#issuecomment-525492564, msbuild was packaged in https://github.com/NixOS/nixpkgs/pull/66299, and it looks like that's true:

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/tools/build-managers/msbuild/default.nix

I think this can be closed?
