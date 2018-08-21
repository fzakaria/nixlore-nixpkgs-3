From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: add pkg-config aliases
Date: Tue, 21 Aug 2018 12:46:45 +0000
Message-ID: <45257.c414661376@nixpkgs.nixlore.dev>
In-Reply-To: <45257@nixpkgs.nixlore.dev>
References: <45257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45257#issuecomment-414661376
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream seems to more or less agree:

> I am not opposed to reinstating the additional pkgconfig files, as long as they do not cause any new and interesting problems. Getting the recent thread memory allocating mess fixed is much higher on my list of priorities however.

So I'll amend the PR to add the pkg-config files unconditionally and be based on stable.
