From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloog: patch to use ppl version 1.0
Date: Sun, 13 Apr 2014 14:50:48 +0000
Message-ID: <2236.c40309286@nixpkgs.nixlore.dev>
In-Reply-To: <2236@nixpkgs.nixlore.dev>
References: <2236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2236#issuecomment-40309286
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `autoreconfHook` doesn't work because of the missing files and I think it doesn't do libtoolize either (I didn't know about it before). I don't know if `cloogppl` is unused, I just discovered it via hydra 's list of broken packages
