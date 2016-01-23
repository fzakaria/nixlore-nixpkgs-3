From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundlerEnv: add wrapper
Date: Sat, 23 Jan 2016 23:38:43 +0000
Message-ID: <12284.c174234603@nixpkgs.nixlore.dev>
In-Reply-To: <12284@nixpkgs.nixlore.dev>
References: <12284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12284#issuecomment-174234603
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, never mind. I didn't give this a close enough read. You're wrapping the Ruby binaries (e.g. `ruby`/`gem`/etc), rather than the individual gems.

That seems appropriate, though I feel like `wrapper` could maybe use a better name.

:+1:
