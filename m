From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.buildenv: don't filter non-python packages
Date: Sat, 17 Sep 2016 20:47:21 +0000
Message-ID: <18696.c247806999@nixpkgs.nixlore.dev>
In-Reply-To: <18696@nixpkgs.nixlore.dev>
References: <18696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18696#issuecomment-247806999
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's only a few places using `buildEnv` so not worried about closure size increases. LGTM

[1]
$ git grep python.buildEnv.overr
