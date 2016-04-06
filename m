From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update python packages pika
Date: Wed, 06 Apr 2016 19:39:56 +0000
Message-ID: <14501.c206527464@nixpkgs.nixlore.dev>
In-Reply-To: <14501@nixpkgs.nixlore.dev>
References: <14501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14501#issuecomment-206527464
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails because of derivations that should be rebuilt but also depend on `sqlalchemy7` (`virtmanager` and `buildbot`). `salut_a_toi` also seems to be broken at the moment.
