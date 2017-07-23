From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.setuptools_scm: 1.15.0 -> 1.15.6
Date: Sun, 23 Jul 2017 10:11:09 +0000
Message-ID: <25581.c317242537@nixpkgs.nixlore.dev>
In-Reply-To: <25581@nixpkgs.nixlore.dev>
References: <25581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25581#issuecomment-317242537
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using this as a build input without also specifying git or mercurial.

Alright, then it indeed makes sense. Note that with the current infra we cannot add `mercurial` as `propagatedBuildInput` because it will mess up `PYTHONPATH`.
