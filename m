From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewall: add support for TCP/UDP port ranges
Date: Wed, 19 Feb 2014 16:13:12 +0000
Message-ID: <1789.c35515523@nixpkgs.nixlore.dev>
In-Reply-To: <1789@nixpkgs.nixlore.dev>
References: <1789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1789#issuecomment-35515523
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 in principle, but it might be nicer if the ranges were specified as attribute sets, e.g. `{ from = 123; to = 456; }` instead of `"123:456"`.
