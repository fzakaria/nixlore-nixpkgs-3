From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CONTRIBUTING.md: add some advice about testing (including tarball evaluation)
Date: Sun, 05 Jul 2015 15:55:12 +0000
Message-ID: <8645.c118635061@nixpkgs.nixlore.dev>
In-Reply-To: <8645@nixpkgs.nixlore.dev>
References: <8645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8645#issuecomment-118635061
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis uses nox-review which works quite reliably. Travis often fails for other reasons, building takes too long, uses too much memory or the log file is too long etc. Should we just standardize on recommending people use `nox-review wip` before commiting the change?
