From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sh: fix tests on Python 3.7
Date: Fri, 21 Dec 2018 21:54:44 +0000
Message-ID: <52607.c449507750@nixpkgs.nixlore.dev>
In-Reply-To: <52607@nixpkgs.nixlore.dev>
References: <52607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52607#issuecomment-449507750
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, they probably test with a different ls, in nixpkgs we use coreutils also for macOS. I would say either do not run those tests or disable checkPhase on macOS.
