From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: fix darwin build by specifying dependency on tornado 4
Date: Sat, 15 Sep 2018 10:33:48 +0000
Message-ID: <46687.c421550396@nixpkgs.nixlore.dev>
In-Reply-To: <46687@nixpkgs.nixlore.dev>
References: <46687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46687#issuecomment-421550396
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build python36Packages.tornado_4 python27Packages.tornado_4 salt
