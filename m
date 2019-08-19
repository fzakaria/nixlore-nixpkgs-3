From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Mon, 19 Aug 2019 15:30:42 +0000
Message-ID: <66762.c522629522@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-522629522
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> What is the likely use case where Nixpkgs is used, Python3 is used but glibc is not used at all?
>Some docker/container stuff. Personally, I don't have a glibc-free usecase.

If we only count the difference between the closure of Python and the closure of Bash, does applying everything but switch to musl give the same benefits as this proposal with switch to musl?
