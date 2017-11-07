From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix praw
Date: Tue, 07 Nov 2017 18:08:01 +0000
Message-ID: <31355.c342570761@nixpkgs.nixlore.dev>
In-Reply-To: <31355@nixpkgs.nixlore.dev>
References: <31355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31355#issuecomment-342570761
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What would be better about it? In my opinion, the version is an attribute of the source, so I prefer to set it there. Furthermore, I don't think we should put any "dependence" on `fetchPypi` in `buildPythonPackage`. Yes, we mostly use `fetchPypi`, but saying we by default fetch from PyPI goes a bit too far in my opinion.
