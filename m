From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: refactor
Date: Mon, 13 May 2019 11:42:07 +0000
Message-ID: <60664.c491788392@nixpkgs.nixlore.dev>
In-Reply-To: <60664@nixpkgs.nixlore.dev>
References: <60664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60664#issuecomment-491788392
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did a force push switching the "with inherit" expressions in the tests to have the inherit inside the "let"s, as well as fixing the nixpkgs import path in the tests.

Edit: looks like I missed one.
