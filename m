From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopher: 3.0.19 -> 4.0.0
Date: Sat, 02 Jan 2027 00:44:42 +0000
Message-ID: <608724.c8294981377@nixpkgs.nixlore.dev>
In-Reply-To: <608724@nixpkgs.nixlore.dev>
References: <608724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608724#issuecomment-8294981377
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unclear to me why the test fails on darwin. They appear to fail (after a successful test case) when re-raising (?) the `NPROCS` `rlimit` to the old value. Maybe this is due to some security/sandbox thing on darwin and can be safely ignored?
