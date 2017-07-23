From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Use more Vulnix dependencies from pythonPackages
Date: Sun, 23 Jul 2017 10:27:02 +0000
Message-ID: <27556.c317243401@nixpkgs.nixlore.dev>
In-Reply-To: <27556@nixpkgs.nixlore.dev>
References: <27556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27556#issuecomment-317243401
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Something changed and some build-time only deps (manuel, transaction) for BTrees and zconfig were suddenly not pulled in.

I figured it was better to fix these issues in pythonPackages and then use these in the vulnix package so any future fixes only require changes in one spot.
