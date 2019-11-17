From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python37Packages.py3status: Fix prefetch replacements
Date: Sun, 17 Nov 2019 16:37:10 +0000
Message-ID: <62645.c554763299@nixpkgs.nixlore.dev>
In-Reply-To: <62645@nixpkgs.nixlore.dev>
References: <62645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62645#issuecomment-554763299
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OTOH, if this package is only meant to be used as an application. Then we can move it out of python-modules and make it it's own application, then using wrapping mechanisms are alright because it should be isolated at the application level, and you don't have to worry about it being imported by other python packages.
