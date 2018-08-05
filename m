From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pybitmessage: 0.6.2 -> 0.6.3.2
Date: Sun, 05 Aug 2018 20:02:04 +0000
Message-ID: <44510.c410544126@nixpkgs.nixlore.dev>
In-Reply-To: <44510@nixpkgs.nixlore.dev>
References: <44510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44510#issuecomment-410544126
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should this explicitly use python3 as well?

No, PyBitmessage is python2 only: https://github.com/Bitmessage/PyBitmessage/blob/b0446ab4ab08def782b7f6fb6b7ca5c8d3d7f0c0/setup.py#L103
@fgaz Please replace `pythonPackages` by `python2Packages` in the entire expression. It makes sense to do so in a separate commit.
