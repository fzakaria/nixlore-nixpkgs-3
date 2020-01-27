From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling glibc for aarch64 on macOS fails
Date: Mon, 27 Jan 2020 05:51:18 +0000
Message-ID: <78590.c578601051@nixpkgs.nixlore.dev>
In-Reply-To: <78590@nixpkgs.nixlore.dev>
References: <78590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78590#issuecomment-578601051
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, when I set `separateDebugInfo` to `false`, the build succeeds. So there's something wrong with that step.
