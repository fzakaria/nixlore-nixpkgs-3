From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udocker: init at 1.1.1
Date: Fri, 02 Feb 2018 11:27:21 +0000
Message-ID: <34493.c362561663@nixpkgs.nixlore.dev>
In-Reply-To: <34493@nixpkgs.nixlore.dev>
References: <34493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34493#issuecomment-362561663
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But according to https://github.com/indigo-dc/udocker/blob/master/tox.ini, tox should simply call `python -m unittest discover --pattern='*_tests.py'` I believe.
I think it is generally not advised to use tox inside Nixpkgs, but @FRidh can certainly clarify this.
