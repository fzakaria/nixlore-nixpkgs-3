From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling openssl for mingw32 fails
Date: Sun, 01 Apr 2018 11:06:08 +0000
Message-ID: <38295.c377779243@nixpkgs.nixlore.dev>
In-Reply-To: <38295@nixpkgs.nixlore.dev>
References: <38295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38295#issuecomment-377779243
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that `./Configure mingw` works (so removing the `${toString cpu.bits}` part).
