From: "svsdep" <svsdep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepass-keepassrpc: init at 1.7.3.1
Date: Thu, 22 Feb 2018 14:13:55 +0000
Message-ID: <35291.c367692953@nixpkgs.nixlore.dev>
In-Reply-To: <35291@nixpkgs.nixlore.dev>
References: <35291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35291#issuecomment-367692953
X-GitHub-Login: svsdep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I also add `assert stdenv.system == "x86_64-linux";` for build bots not to try to build it on unsupported platforms, or specifying correct `platforms` is enough?
