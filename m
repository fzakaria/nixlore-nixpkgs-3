From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.0.20 -> 5.1.2 (and guest additions)
Date: Sun, 04 Sep 2016 15:38:21 +0000
Message-ID: <17502.c244610284@nixpkgs.nixlore.dev>
In-Reply-To: <17502@nixpkgs.nixlore.dev>
References: <17502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17502#issuecomment-244610284
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After #18283 has been merged, we really should have a look at this one, but keep in mind that 5.1 uses qt5, not qt4, so that has to be taken into consideration in addition to the changes caused by #18026.
