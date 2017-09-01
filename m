From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Flexget: 2.10.40 -> 2.10.83
Date: Fri, 01 Sep 2017 16:52:19 +0000
Message-ID: <28858.c326630884@nixpkgs.nixlore.dev>
In-Reply-To: <28858@nixpkgs.nixlore.dev>
References: <28858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28858#issuecomment-326630884
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:) https://github.com/NixOS/nixpkgs/pull/28615

If you want to continue this, could cherry pick the packages, where I moved python packages out of `pythonPackages` into their own files. This helps in future, because we have automated updates of packages living in `python-modules`.
