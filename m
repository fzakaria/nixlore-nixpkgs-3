From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Our current (after-staging-merge) lacks CC environment variable for the gcc variety
Date: Mon, 17 Nov 2014 07:15:05 +0000
Message-ID: <4997.c63267739@nixpkgs.nixlore.dev>
In-Reply-To: <4997@nixpkgs.nixlore.dev>
References: <4997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4997#issuecomment-63267739
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. I wonder if we even want to set it at some point to make it simpler for no-autotools derivations to support non-trivial c compilers automatically. Or are we going to rely on the `cc` command in all cases?
