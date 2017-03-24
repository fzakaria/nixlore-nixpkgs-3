From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeblocks: 13.12 -> 16.01
Date: Fri, 24 Mar 2017 18:11:14 +0000
Message-ID: <24074.c289102990@nixpkgs.nixlore.dev>
In-Reply-To: <24074@nixpkgs.nixlore.dev>
References: <24074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24074#issuecomment-289102990
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it was obviously never attempted before, and linking `libltld.so`
statically should be an interesting exercise in build systems anyway.

(I do know that arch mismatch would kill static linking)
