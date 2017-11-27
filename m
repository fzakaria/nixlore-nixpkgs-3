From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pygobject:_3.24.1_=E2=86=92_3.26.1?=
Date: Mon, 27 Nov 2017 14:42:25 +0000
Message-ID: <32034.c347202152@nixpkgs.nixlore.dev>
In-Reply-To: <32034@nixpkgs.nixlore.dev>
References: <32034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32034#issuecomment-347202152
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not like the `postPatch` section in the pycairo expression, is not there a better way to set the [install_base](https://github.com/pygobject/pycairo/blob/master/setup.py#L152)? How do other python packages solve this?
