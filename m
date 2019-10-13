From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libbsd-0.10.0 broken on macOS
Date: Sun, 13 Oct 2019 14:11:21 +0000
Message-ID: <71081.c541421694@nixpkgs.nixlore.dev>
In-Reply-To: <71081@nixpkgs.nixlore.dev>
References: <71081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71081#issuecomment-541421694
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, my bad.  I've reverted it on master in 9e7582c for now.

Maintaining the Darwin patch in nixpkgs is too much overhead but @matthewbauer [already sent it upstream](https://gitlab.freedesktop.org/libbsd/libbsd/merge_requests/3).
