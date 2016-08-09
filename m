From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rustcBeta: Fix build
Date: Tue, 09 Aug 2016 06:28:16 +0000
Message-ID: <17316.c238465040@nixpkgs.nixlore.dev>
In-Reply-To: <17316@nixpkgs.nixlore.dev>
References: <17316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17316#issuecomment-238465040
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, evaluation doesn't work on Darwin as `http-parser` is marked on darwin as of ea14f5c86dd1e28e4cf367c311353efb713e1a9e

Any ideas? `http-parser` is a dependency of `libgit2`
