From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Speed up parsing @args.rsp compiler arguments
Date: Wed, 14 Jun 2017 14:55:08 +0000
Message-ID: <26554.c308457286@nixpkgs.nixlore.dev>
In-Reply-To: <26554@nixpkgs.nixlore.dev>
References: <26554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26554#issuecomment-308457286
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to be getting a failure building ghc-7.10.3  https://gist.github.com/pbogdan/9f40ebd95cdbbba3e7408ac18c8327a4 😕 Can't debug further right now but looks like something related to treatment of arguments enclosed within escaped quotes.
