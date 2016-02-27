From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: fix hidden dependency on ul(1) on Linux
Date: Sat, 27 Feb 2016 00:14:40 +0000
Message-ID: <13368.c189534030@nixpkgs.nixlore.dev>
In-Reply-To: <13368@nixpkgs.nixlore.dev>
References: <13368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13368#issuecomment-189534030
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I can reproduce the issue now. Can you just use `substituteInPlace` instead of `sed` ? After a bit of testing this could be merged quite quickly.
