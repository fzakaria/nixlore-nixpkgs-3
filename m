From: "guyonvarch" <guyonvarch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cassandra: add procps dep only on linux
Date: Thu, 06 Oct 2016 19:11:31 +0000
Message-ID: <19299.c252060108@nixpkgs.nixlore.dev>
In-Reply-To: <19299@nixpkgs.nixlore.dev>
References: <19299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19299#issuecomment-252060108
X-GitHub-Login: guyonvarch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that must be the reason for the required `allowBroken`. I updated the commit.

The build succeeds without errors and on OS X with the removal of procps. However, I didn't confirm that every binary works as expected, except for `cassandra`, on a minimal use case.
