From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python: introduce NIX_PYTHONPREFIX in order to set site.PREFIXES
Date: Fri, 13 Mar 2020 08:18:44 +0000
Message-ID: <82453.c598603751@nixpkgs.nixlore.dev>
In-Reply-To: <82453@nixpkgs.nixlore.dev>
References: <82453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82453#issuecomment-598603751
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I was unaware that `site.PREFIXES` was actually used for something. The documentation on it is also appalling.

As I mentioned in https://github.com/NixOS/nixpkgs/pull/82405 I want to look this weekend in creating a function in `site.py` that works similar to `venv` but that we can use. I intend to intrroduce an env `NIX_PYTHONHOME` that would replaces the porposed `NIX_PYTHONPREFIX`, `NIX_PYTHONEXECUTABLE` and the main use case of `NIX_PYTHONPATH`.
