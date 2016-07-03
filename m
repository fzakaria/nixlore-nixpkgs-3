From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio: 8.0 -> 9.0
Date: Sun, 03 Jul 2016 18:53:13 +0000
Message-ID: <16674.c230168996@nixpkgs.nixlore.dev>
In-Reply-To: <16674@nixpkgs.nixlore.dev>
References: <16674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16674#issuecomment-230168996
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Rebuilt my NixOS ystem with this PR. Sound still works :-)
- Rebuilding all revdeps takes too much time/space for my PC. (And Travis is out-of-diskspace.)
- ABI tracker says it's 100% compatible: http://abi-laboratory.pro/tracker/timeline/pulseaudio/

If nobody objects, or wants this to go via staging, I'll merge soon (to master).
