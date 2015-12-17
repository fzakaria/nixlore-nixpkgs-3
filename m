From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang calls readlink on PATH
Date: Thu, 17 Dec 2015 10:06:45 +0000
Message-ID: <6447.c165406280@nixpkgs.nixlore.dev>
In-Reply-To: <6447@nixpkgs.nixlore.dev>
References: <6447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6447#issuecomment-165406280
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, ghc 7.10.2 has `readlink` in `$PATH`, so I don't see any way that it could be missing. If you could the actual command you've run and the actual output that command produced, then that would be very helpful.
