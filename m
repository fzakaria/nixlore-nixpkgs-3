From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1.1 -> 8.2, rework debug-info-from-env
Date: Fri, 02 Nov 2018 17:18:06 +0000
Message-ID: <46229.c435449640@nixpkgs.nixlore.dev>
In-Reply-To: <46229@nixpkgs.nixlore.dev>
References: <46229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46229#issuecomment-435449640
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can disable "format" hardening here to fix it. It's weird that Clang errors but GCC doesn't. It seems like they both should on this. It would be good to get a patch here for GDB to fix these.
