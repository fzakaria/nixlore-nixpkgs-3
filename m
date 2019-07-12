From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] palemoon: 27.9.4 -> 28.6.0.1, refactor
Date: Fri, 12 Jul 2019 08:41:01 +0000
Message-ID: <64499.c510803852@nixpkgs.nixlore.dev>
In-Reply-To: <64499@nixpkgs.nixlore.dev>
References: <64499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64499#issuecomment-510803852
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think those exceptions are *"fine"?* Their [fully-endorsed](http://linux.palemoon.org) [Fedora builds](https://copr-be.cloud.fedoraproject.org/results/bgstack15/palemoon/fedora-28-x86_64/00965175-palemoon/) throw the exact same errors in their build log, with branding and all.

I still want to work on the build inputs abit and see what's redundant, but it should otherwise be done imo.
