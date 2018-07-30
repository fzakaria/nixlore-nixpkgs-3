From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xapian: 1.4.5 -> 1.4.7
Date: Mon, 30 Jul 2018 20:37:46 +0000
Message-ID: <42940.c409001788@nixpkgs.nixlore.dev>
In-Reply-To: <42940@nixpkgs.nixlore.dev>
References: <42940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42940#issuecomment-409001788
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42940&attempt_id=635c69cd-59ed-4dea-a23e-cc9074a87e5f)

Attempted: xapian, notmuch, mu, recoll

Partial log (click to expand)
```
/nix/store/2lmbvp0lf6jpmhl3w5jski064ip6ib0r-recoll-1.23.7/share/recoll/filters/rclaudio: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/x808ih1lb5bkzk4w1wj054hpa0xyx4cj-python-2.7.15/bin/python2"
/nix/store/2lmbvp0lf6jpmhl3w5jski064ip6ib0r-recoll-1.23.7/share/recoll/filters/rclfb2: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/2lmbvp0lf6jpmhl3w5jski064ip6ib0r-recoll-1.23.7/share/recoll/filters/rclsoff-flat.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/x808ih1lb5bkzk4w1wj054hpa0xyx4cj-python-2.7.15/bin/python2"
/nix/store/2lmbvp0lf6jpmhl3w5jski064ip6ib0r-recoll-1.23.7/share/recoll/filters/rclokulnote: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/2lmbvp0lf6jpmhl3w5jski064ip6ib0r-recoll-1.23.7/share/recoll/filters/rclkwd: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/2lmbvp0lf6jpmhl3w5jski064ip6ib0r-recoll-1.23.7/lib/recoll/librecoll-1.23.7.dylib: fixing dylib
/nix/store/mvyh2nfm4dz41wjn729w3wkg7z6cnz5c-xapian-1.4.7
/nix/store/9ddkz1hypjkrlkbl7fg7cbnjrjlapr6v-notmuch-0.27
/nix/store/n8c2b8is5fbmsmi01jwj1lrpsa5dk1dr-mu-1.0
/nix/store/2lmbvp0lf6jpmhl3w5jski064ip6ib0r-recoll-1.23.7
```
