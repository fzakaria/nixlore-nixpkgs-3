From: "markusscherer" <markusscherer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idea-ultimate: libasyncProfiler.so cannot find libstdc++.so.6
Date: Mon, 07 Sep 2020 08:32:36 +0000
Message-ID: <66384.c688162040@nixpkgs.nixlore.dev>
In-Reply-To: <66384@nixpkgs.nixlore.dev>
References: <66384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66384#issuecomment-688162040
X-GitHub-Login: markusscherer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried and it still reproduces with 2019.3, the workaround with modifying `LD_LIBRARY_PATH` in the run configurations also still works.
