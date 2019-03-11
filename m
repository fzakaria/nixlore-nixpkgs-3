From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bpython depends on which
Date: Mon, 11 Mar 2019 13:57:58 +0000
Message-ID: <56941.c471548847@nixpkgs.nixlore.dev>
In-Reply-To: <56941@nixpkgs.nixlore.dev>
References: <56941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56941#issuecomment-471548847
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should patch the call of `which` in https://github.com/bpython/bpython/blob/0.17.1-release/bpython/clipboard.py using `substituteAll`.
cc maintainer @flokli
