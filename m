From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix bad patch and fix run-time dependency on gcc
Date: Tue, 16 Jul 2019 16:17:29 +0000
Message-ID: <64395.r262532463@nixpkgs.nixlore.dev>
In-Reply-To: <64395@nixpkgs.nixlore.dev>
References: <64395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64395#pullrequestreview-262532463
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

What happened to the isScript check? I don't think it's a good idea to leave it out, given that this wasn't caught by the testsuite last time.
