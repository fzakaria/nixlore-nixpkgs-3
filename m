From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make python interpreters manylinux aware
Date: Mon, 16 Dec 2019 14:32:45 +0000
Message-ID: <75757.c566086237@nixpkgs.nixlore.dev>
In-Reply-To: <75757@nixpkgs.nixlore.dev>
References: <75757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75757#issuecomment-566086237
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All in all, I am leaning now more to removing _manylinux.py again. It makes sense when only dealing with pure builds, but with impure it's harder, and at that point users are on their own anyway, so let's not hinder them.

:+1: This approach will simplify things so much.
