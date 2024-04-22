From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: `python setup.py test` is deprecated
Date: Mon, 22 Apr 2024 21:45:46 +0000
Message-ID: <71897.c2071006021@nixpkgs.nixlore.dev>
In-Reply-To: <71897@nixpkgs.nixlore.dev>
References: <71897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71897#issuecomment-2071006021
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the "setup.py test" command is only ran today if `format = "setuptools";` is set, which is no longer the default since https://github.com/NixOS/nixpkgs/pull/254136.

I think we can close this, but I'll defer to @FRidh 's judgement
