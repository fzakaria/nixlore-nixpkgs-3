From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix git annex: fix sha256 hash
Date: Sun, 14 May 2017 21:29:02 +0000
Message-ID: <25758.c301341256@nixpkgs.nixlore.dev>
In-Reply-To: <25758@nixpkgs.nixlore.dev>
References: <25758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25758#issuecomment-301341256
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The test suite isn't finding the git-annex-shell binary to test with

I committed a fix for that issue already, but now the test suite fails
with different errors altogether. Not sure why that is, but I've
contacted the upstream author and asked for assistance.
