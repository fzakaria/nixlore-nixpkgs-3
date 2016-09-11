From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: add support for x86_64-darwin
Date: Sun, 11 Sep 2016 22:36:07 +0000
Message-ID: <17861.c246209416@nixpkgs.nixlore.dev>
In-Reply-To: <17861@nixpkgs.nixlore.dev>
References: <17861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17861#issuecomment-246209416
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was that I was using `stdenv.lib.optional` instead of `stdenv.lib.optionals`, which somehow worked against master at the time. I've applied the fix and rebased.
