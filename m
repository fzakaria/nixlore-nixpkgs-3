From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: build with gmime2 for now
Date: Thu, 19 Apr 2018 11:47:47 +0000
Message-ID: <39146.c382705476@nixpkgs.nixlore.dev>
In-Reply-To: <39146@nixpkgs.nixlore.dev>
References: <39146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39146#issuecomment-382705476
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR will break notmuch show --decrypt. See

Subject: bug: notmuch show --decrypt leads to SIGSEGV
Date: Tue, 15 Aug 2017 10:37:31 -0700

on notmuch ML.

I would temporary disable tests instead.
