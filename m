From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] abseil-cpp_2026*: add {cmake,pkg}ConfigModules and tests
Date: Mon, 28 Dec 2026 14:45:15 +0000
Message-ID: <608481.c8153967063@nixpkgs.nixlore.dev>
In-Reply-To: <608481@nixpkgs.nixlore.dev>
References: <608481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608481#issuecomment-8153967063
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it really make sense to hard-code all those module names?

I think it makes as much sense to list a large number of modules as it does a small one.
In my experience so far there are only a few packages (cloud stuff) that have excessive module counts like this, and I value the consistency of providing them all as valid metadata.

But feel free to close if you think it's not useful enough.
