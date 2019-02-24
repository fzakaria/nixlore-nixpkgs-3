From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minetime: init at 1.4.12
Date: Sun, 24 Feb 2019 00:18:25 +0000
Message-ID: <56259.c466716839@nixpkgs.nixlore.dev>
In-Reply-To: <56259@nixpkgs.nixlore.dev>
References: <56259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56259#issuecomment-466716839
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* rebased onto master for final appimagetools that was merged
* switched to `functionArgs`, seems okay but take a look please
* I previously dropped `inherit name extraPkgs` in `wrapType1`  which I've restored, not sure what that's about.

re:third point maybe that isn't needed since `args` is merged in anyway, shrug.
