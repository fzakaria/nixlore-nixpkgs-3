From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is there both an `intel-gpu-tools` and an `xorg.intelgputools`?
Date: Wed, 18 Jan 2017 20:49:48 +0000
Message-ID: <21976.c273597492@nixpkgs.nixlore.dev>
In-Reply-To: <21976@nixpkgs.nixlore.dev>
References: <21976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21976#issuecomment-273597492
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes the separate expression is easier to maintain. In fact I wasn't are of the expression in xorg. I've created #21979 to remove xorg.intelgputools.
