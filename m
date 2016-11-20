From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ghc response fix
Date: Sun, 20 Nov 2016 00:56:31 +0000
Message-ID: <20561.c261750596@nixpkgs.nixlore.dev>
In-Reply-To: <20561@nixpkgs.nixlore.dev>
References: <20561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20561#issuecomment-261750596
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess my point is: writing a temporary response file a sensible idea that will help on platforms with command line limits, at the expense of making the wrapper more complex on all platforms.  Its the added complexity that made me wary of doing it.
