From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] locustio: 0.7.2 -> 0.7.5
Date: Thu, 14 Sep 2017 08:35:04 +0000
Message-ID: <29345.c329413402@nixpkgs.nixlore.dev>
In-Reply-To: <29345@nixpkgs.nixlore.dev>
References: <29345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29345#issuecomment-329413402
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per @FRidh we don't keep multiple versions, so upgrading gevent to 1.2.2. There's lots of build failures with nox review, but a lot of those are broken already and in the list of packages to fix. Splitting out other changes to new PR's and moving locustio into it's own module.
