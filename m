From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jackmix: add to nixpkgs
Date: Fri, 02 Oct 2015 22:06:05 +0000
Message-ID: <10152.c145167282@nixpkgs.nixlore.dev>
In-Reply-To: <10152@nixpkgs.nixlore.dev>
References: <10152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10152#issuecomment-145167282
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor sounds good. But I think pulling in pkgs is from the examples in the wiki. I will probably change that with the next cleanup.

@lethalman as far as I have seen during my local compiles, the jack/jack.h of jack2 also includes uuid/uuid.h. At least both jack-versions should share the header.
