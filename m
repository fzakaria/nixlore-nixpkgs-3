From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm-7.0.1 build fails: undefined reference to `__divmoddi4'
Date: Sat, 22 Jan 2022 22:30:28 +0000
Message-ID: <56457.c1019369460@nixpkgs.nixlore.dev>
In-Reply-To: <56457@nixpkgs.nixlore.dev>
References: <56457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56457#issuecomment-1019369460
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to close this because "rebuild a system that depends on rustc/cargo" does not reproduce this bug any more on NixOS 21.11. If this is still an issue elsewhere, maybe this should have a new issue with a good reproducer?
