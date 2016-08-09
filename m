From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gyp: Fix sandboxed build on stdenvDarwinPure
Date: Tue, 09 Aug 2016 07:54:09 +0000
Message-ID: <10140.c238480258@nixpkgs.nixlore.dev>
In-Reply-To: <10140@nixpkgs.nixlore.dev>
References: <10140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10140#issuecomment-238480258
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we take another look at this? It would solve an issue blocking https://github.com/NixOS/nixpkgs/pull/17316 and deprecate https://github.com/NixOS/nixpkgs/pull/17609.

(The PR applies cleanly on my darwin box, but trying to build `gyp` with sandbox enabled complains that it specifies a sandbox profile)
