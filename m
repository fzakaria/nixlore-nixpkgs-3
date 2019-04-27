From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxwidgets 3.1.0 -> 3.1.2
Date: Sat, 27 Apr 2019 17:46:17 +0000
Message-ID: <60331.c487306235@nixpkgs.nixlore.dev>
In-Reply-To: <60331@nixpkgs.nixlore.dev>
References: <60331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60331#issuecomment-487306235
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's going to break things, unfortunately. I had to work around the fact that there was no `--enable-compat26` flag in 3.1.2. Also looks like there is some error with `--enable-universal-binaries` missing on x86_64-darwin.
