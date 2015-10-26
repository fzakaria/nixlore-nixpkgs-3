From: "zhou13" <zhou13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: can not use imperatively installed packages as libraries
Date: Mon, 26 Oct 2015 21:36:30 +0000
Message-ID: <10597.c151291680@nixpkgs.nixlore.dev>
In-Reply-To: <10597@nixpkgs.nixlore.dev>
References: <10597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10597#issuecomment-151291680
X-GitHub-Login: zhou13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any reason against this? Append the local profile path with python version in `pkgs/development/python-modules/recursive-pth-loader/sitecustomize.py` seems to be a elegant solution for me.  You do not even need to touch `$PYTHONPATH`.
