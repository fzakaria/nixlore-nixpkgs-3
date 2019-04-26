From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.jinja2: 2.10 -> 2.10.1
Date: Fri, 26 Apr 2019 07:23:04 +0000
Message-ID: <60251.c486955241@nixpkgs.nixlore.dev>
In-Reply-To: <60251@nixpkgs.nixlore.dev>
References: <60251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60251#issuecomment-486955241
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just discovered that the upgrade is already in staging. ~Not sure if this can be merged directly into master.~
EDIT: It definitely can't. We should thus backport 5bcf82723a2819dc1f45351136dae089d100c20a to staging-19.03.
