From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build more slow python packages in Hydra
Date: Wed, 10 May 2017 11:08:01 +0000
Message-ID: <25630.c300449848@nixpkgs.nixlore.dev>
In-Reply-To: <25630@nixpkgs.nixlore.dev>
References: <25630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25630#issuecomment-300449848
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO building small packages too would be nice. Regressions like #25530 can go undetected because they're not built on hydra. Or is there some other mechanism in place that can detect them?
