From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: add liquid rescale build option
Date: Mon, 18 Jan 2021 19:11:26 +0000
Message-ID: <83149.c762427079@nixpkgs.nixlore.dev>
In-Reply-To: <83149@nixpkgs.nixlore.dev>
References: <83149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83149#issuecomment-762427079
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback! Per SuperSandro2000's suggestion, I've left this on master. I've made the recommended modifications. Sorry for the long delay on fixing this.

Changes:
- rebased onto head master
- copied changes to imagemagick 7.0 package
- removed `=yes` from `--with-lqr` flag.
- disabled liblqr when building `imagemagick_light` and `imagemagick7_light` packages.

Hopefully this passes CI.
