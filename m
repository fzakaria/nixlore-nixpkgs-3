From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Export & Compare NixOS configurations.
Date: Sat, 13 Aug 2022 10:59:34 +0000
Message-ID: <7092.c1214138033@nixpkgs.nixlore.dev>
In-Reply-To: <7092@nixpkgs.nixlore.dev>
References: <7092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7092#issuecomment-1214138033
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any ways we can take this forward? Simple first steps?

@Profpatsch Flakes solved this for me. NixOS records the git revision of the configuration repo [0].

[0] https://www.tweag.io/blog/2020-07-31-nixos-flakes/#hermetic-evaluation
