From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openblas, numpy: fix w/musl
Date: Mon, 19 Mar 2018 18:33:52 +0000
Message-ID: <37047.c374319214@nixpkgs.nixlore.dev>
In-Reply-To: <37047@nixpkgs.nixlore.dev>
References: <37047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37047#issuecomment-374319214
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes me sad to disable openmp but other distributions seem to be doing the same (Alpine) or skipping this version of OpenBlas altogether due to this and other bugs.  At least this seems to work.
