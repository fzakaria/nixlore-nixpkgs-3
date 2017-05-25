From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: add sitecustomize.py, listen to NIX_PYTHONPATH and NIX_PYTHON_SCRIPT_NAME
Date: Thu, 25 May 2017 13:52:28 +0000
Message-ID: <25985.c304015202@nixpkgs.nixlore.dev>
In-Reply-To: <25985@nixpkgs.nixlore.dev>
References: <25985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25985#issuecomment-304015202
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRIdh I think I have possibly found an actual case for (5): `meson`. See 0ee8160aa457507c89b1f42a763d3c16c9373970. *sigh*

(That's not strictly (5), it's just that sometimes `meson` is run by user and sometimes as `python ${meson}/bin/meson` IIUC)
