From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vultr: init at 0.1.2
Date: Mon, 06 Jul 2015 04:16:39 +0000
Message-ID: <8532.c118708875@nixpkgs.nixlore.dev>
In-Reply-To: <8532@nixpkgs.nixlore.dev>
References: <8532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8532#issuecomment-118708875
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman I've disabled tests with `doCheck = false;` and added a brief comment explaining why.

I believe the TravisCI build has succeeded for python 2.7, 3.3, and 3.4, but failed for pypy, due to pypy compilation. I have built and tested `pypyPackages.vultr` on the nixos-unstable branch and it works fine.
