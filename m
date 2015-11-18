From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy: 2.6.0 -> 4.0.0
Date: Wed, 18 Nov 2015 11:17:49 +0000
Message-ID: <11118.c157682157@nixpkgs.nixlore.dev>
In-Reply-To: <11118@nixpkgs.nixlore.dev>
References: <11118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11118#issuecomment-157682157
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update currently applies cleanly to `buildPythonPackage+wheels`. You can use the following commands:

```
git fetch https://github.com/bendlas/nixpkgs.git update-pypy
git cherry-pick FETCH_HEAD
```
