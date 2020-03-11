From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hnix doesn't build on nixos-unstable
Date: Wed, 11 Mar 2020 00:55:19 +0000
Message-ID: <82233.c597390435@nixpkgs.nixlore.dev>
In-Reply-To: <82233@nixpkgs.nixlore.dev>
References: <82233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82233#issuecomment-597390435
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pmiddend Thanks for reporting this.

We'd appreciate a PR fixing this, although it might be easiest just to get upstream to release a version that supports a newer `regex-base`.

Also, getting `hnix` in Stackage would help prevent this problem in the future.
