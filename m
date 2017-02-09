From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: determinism of the interpreters and bytecode (pyc) files
Date: Thu, 09 Feb 2017 14:36:55 +0000
Message-ID: <22570.c278659200@nixpkgs.nixlore.dev>
In-Reply-To: <22570@nixpkgs.nixlore.dev>
References: <22570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22570#issuecomment-278659200
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @edanaher. I thought that path wasn't relevant for the writing but apparently it is then.

Looking at the [diffoscope result](https://gist.github.com/d40f24fd6b636ba40d345ff3f12a0aaa) all that is left I think are [sets](https://github.com/NixOS/nixpkgs/pull/22585#issuecomment-278643617). I've discussing this issue on `python-dev`.
