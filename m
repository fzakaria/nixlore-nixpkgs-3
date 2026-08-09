From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 13:45:24 +0000
Message-ID: <550761.c5231836951@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#issuecomment-5231836951
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809134524.3b5OjzkSyOqj5HHhEKJPCyyeCfMFj59Gygq5Acm02tw@z>

> How does this work on the consumer side? Is this handled automagically someho?

not automagically, but it will allow you to simply add `buildPackages.qtdeclarative.propagatedCmakeFlags` to `cmakeFlags` of consumers.

Let's postpone this idea to after all the other more important review comments are resolved.
