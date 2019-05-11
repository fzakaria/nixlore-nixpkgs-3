From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.5.7 -> 0.5.8
Date: Sat, 11 May 2019 00:14:56 +0000
Message-ID: <60539.c491462350@nixpkgs.nixlore.dev>
In-Reply-To: <60539@nixpkgs.nixlore.dev>
References: <60539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60539#issuecomment-491462350
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just look through solidity's `git diff v0.5.7 v0.5.8`, and looks like there is no obvious thing that will cause link failure. I guess someone have access to MacOS need to do `git bisect` to find out the problematic commit, or we can simply not patch our custom shared library patch when build on MacOS.
