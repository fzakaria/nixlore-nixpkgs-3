From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pull requests becoming stale
Date: Tue, 12 Jun 2018 16:15:22 +0000
Message-ID: <41793.c396648102@nixpkgs.nixlore.dev>
In-Reply-To: <41793@nixpkgs.nixlore.dev>
References: <41793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41793#issuecomment-396648102
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Earlier there was an experiment with [nixbot](https://github.com/kragniz/nixbot) which merges when asked by maintainers of expressions. With some small improvements, mainly getting rid of `maintainer-paths.json`, I think that would be a major step forward. We should also include at that point an additional `meta` attribute from blacklisting certain derivations to be merged that way though.
