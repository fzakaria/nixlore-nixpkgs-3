From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-up: not a python package
Date: Fri, 06 Jan 2017 19:53:30 +0000
Message-ID: <21710.c270990206@nixpkgs.nixlore.dev>
In-Reply-To: <21710@nixpkgs.nixlore.dev>
References: <21710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21710#issuecomment-270990206
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thinking of maybe adding op option to `buildPythonPackage` that by default always removes `tests*` after installation and `checkPhase`.
