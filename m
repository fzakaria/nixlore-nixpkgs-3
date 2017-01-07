From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qualia: init at 1.0.0
Date: Sat, 07 Jan 2017 19:02:20 +0000
Message-ID: <21740.c271102893@nixpkgs.nixlore.dev>
In-Reply-To: <21740@nixpkgs.nixlore.dev>
References: <21740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21740#issuecomment-271102893
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you mentioned on IRC this is an application and not a library. Therefore, it should indeed be called from `all-packages.nix`. However, in that case it shouldn't be in `python-packages.nix` but somewhere else in the Nixpkgs tree depending on what kind of application this is.
