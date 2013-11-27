From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spidermonkey build problem
Date: Wed, 27 Nov 2013 11:40:11 +0000
Message-ID: <1279.c29378095@nixpkgs.nixlore.dev>
In-Reply-To: <1279@nixpkgs.nixlore.dev>
References: <1279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1279#issuecomment-29378095
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the error message you're seeing comes from _make_, not from the compiler nor from the linker. I'm sure the compiler _would_ find the library if it were run, but make doesn't run the compiler.
