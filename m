From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workrave: add missing dependencies
Date: Sun, 24 Apr 2016 20:11:36 +0000
Message-ID: <14944.c214030331@nixpkgs.nixlore.dev>
In-Reply-To: <14944@nixpkgs.nixlore.dev>
References: <14944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14944#issuecomment-214030331
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing this!

Just curious: why not pull in libSM (and libICE, although interestingly, the package builds fine without it) directly like libXtst? Or vice-versa (using `xorg.libXtst` instead)?
