From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.asana: 0.7.0 -> 0.7.1
Date: Mon, 06 Aug 2018 19:39:36 +0000
Message-ID: <44561.c410828614@nixpkgs.nixlore.dev>
In-Reply-To: <44561@nixpkgs.nixlore.dev>
References: <44561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44561#issuecomment-410828614
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~What do you think of just applying https://github.com/Asana/python-asana/commit/80919ea8ae56fb8da5d90b0594009ac028068f73?~
EDIT: Just saw this doesn't touch `setup.py`, so it won't work. However, we shouldn't be more strict than upstream, i.e. just use the version bounds from above commit.
