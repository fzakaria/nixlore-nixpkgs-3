From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wootility: add darwin support; wootility: 5.4.2 -> 5.4.3; wootility: add debtquity as maintainer
Date: Fri, 04 Dec 2026 21:03:18 +0000
Message-ID: <593907.rc4805932302@nixpkgs.nixlore.dev>
In-Reply-To: <593907.patch.1399ecc0260a@nixpkgs.nixlore.dev>
References: <593907@nixpkgs.nixlore.dev> <593907.patch.1399ecc0260a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593907#discussion_r4805932302
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204210318.c6yHDI8iTSgXeY_LSX-EPYOVOqV4b3zzDO-Ofnl1QHw@z>

> diff --git a/pkgs/by-name/wo/wootility/update.sh b/pkgs/by-name/wo/wootility/update.sh

I don't really like parsing a webpage for this. The original worked on a machine readable file and there is a feed as well for mac at least:
wootility-updates.ams3.cdn.digitaloceanspaces.com/wootility-mac/latest-mac.yml
