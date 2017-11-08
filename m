From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 20.0 -> 20.1
Date: Wed, 08 Nov 2017 07:06:28 +0000
Message-ID: <31380.c342729252@nixpkgs.nixlore.dev>
In-Reply-To: <31380@nixpkgs.nixlore.dev>
References: <31380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31380#issuecomment-342729252
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`beamPackages` unfortunately rotted over time, since `hex2nix` mechanism is so hard to operate currently. 

Plan to fix this is in #11748 and this issue has been reported in #26279. The only thing I can do quickly is drop most of `beamPackages`, since AFAIK they are not currently used by anyone.
