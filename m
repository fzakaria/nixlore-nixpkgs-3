From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Disable nscd caching
Date: Sat, 17 Nov 2018 22:21:36 +0000
Message-ID: <50316.c439651823@nixpkgs.nixlore.dev>
In-Reply-To: <50316@nixpkgs.nixlore.dev>
References: <50316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50316#issuecomment-439651823
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because when I last tried it, `enable-cache no` means "don't handle via nscd but fall back to dlopen()".

If you wrote a test for it isn't it a simple matter of running that with the change to see if it works or not?
