From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't reproduce a Hydra build
Date: Mon, 25 Apr 2016 06:47:27 +0000
Message-ID: <14866.c214164670@nixpkgs.nixlore.dev>
In-Reply-To: <14866@nixpkgs.nixlore.dev>
References: <14866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14866#issuecomment-214164670
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think my initial guess in the OP was correct.
Looking at #6227 it seems that /usr/bin/env may not be present in chroot on some of NixOS versions. I don't know what Hydra has, but my system does have a /usr/bin/env in chroot.
