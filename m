From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: make it possible to disable the python setup-hook
Date: Tue, 05 Mar 2019 20:16:10 +0000
Message-ID: <56907.c469840982@nixpkgs.nixlore.dev>
In-Reply-To: <56907@nixpkgs.nixlore.dev>
References: <56907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56907#issuecomment-469840982
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without this it's impossible to use a python binary that depends on a
different python version then what's used during the current build.

I don't follow you here. The hook sets `PYTHONPATH`. How can that in any way prevent you from doing something?
