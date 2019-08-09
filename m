From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: fix man pages collisions
Date: Fri, 09 Aug 2019 10:03:03 +0000
Message-ID: <66317.c519861729@nixpkgs.nixlore.dev>
In-Reply-To: <66317@nixpkgs.nixlore.dev>
References: <66317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66317#issuecomment-519861729
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will be `man 1ssl ts` or `man openssl-ts`. If `man ts` worked before, it will still be available. So the only change is that the man pages can be accessed with `man 1ssl ts` in case of ambiguity.
