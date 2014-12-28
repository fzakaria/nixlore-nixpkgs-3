From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Update tribler
Date: Sun, 28 Dec 2014 16:38:13 +0000
Message-ID: <5418.c68211955@nixpkgs.nixlore.dev>
In-Reply-To: <5418@nixpkgs.nixlore.dev>
References: <5418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5418#issuecomment-68211955
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gavinrogers you do need to use the full revision name for the tag `refs/tags/v6.4.0` otherwise it won't work for anyone. The reason you believe it works for you is because you probably already fetched it in the past so nix is able to find it just by sha256 and name.
