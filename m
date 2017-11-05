From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patching packages that ship a configure script requires significant overrides
Date: Sun, 05 Nov 2017 09:51:30 +0000
Message-ID: <31236.c341958014@nixpkgs.nixlore.dev>
In-Reply-To: <31236@nixpkgs.nixlore.dev>
References: <31236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31236#issuecomment-341958014
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 have you tried adding the `autoreconfHook` instead?
