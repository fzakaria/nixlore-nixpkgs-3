From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Replace netcat-openbsd with libressl
Date: Sun, 29 Apr 2018 21:41:34 +0000
Message-ID: <39634.c385284162@nixpkgs.nixlore.dev>
In-Reply-To: <39634@nixpkgs.nixlore.dev>
References: <39634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39634#issuecomment-385284162
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually if it does really need it, we can probably still apply this patch (with minor modifications):

https://sources.debian.org/patches/netcat-openbsd/1.105-7/0006-quit-timer.patch/

Which enables the -q flag. We would definitely want to upstream it to OpenBSD. I strongly dislike Debian's tendency of "patch hording".
