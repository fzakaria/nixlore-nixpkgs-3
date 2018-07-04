From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glava: init at v1.4.5
Date: Wed, 04 Jul 2018 01:12:05 +0000
Message-ID: <42103.c402333906@nixpkgs.nixlore.dev>
In-Reply-To: <42103@nixpkgs.nixlore.dev>
References: <42103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42103#issuecomment-402333906
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work if I just copy the libs from `libGL` through `cp -r ${libGL}/lib $out/lib`. Don't know whether or not I should just copy the required libs from the package.
