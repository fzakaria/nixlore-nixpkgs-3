From: "lpereira" <lpereira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lwan: fix w/musl re:secure_getenv (fix build)
Date: Thu, 23 Jan 2020 16:35:48 +0000
Message-ID: <77847.c577762422@nixpkgs.nixlore.dev>
In-Reply-To: <77847@nixpkgs.nixlore.dev>
References: <77847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77847#issuecomment-577762422
X-GitHub-Login: lpereira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!   Thinking about setting up a buildbot instance running Musl to catch these kinds of issues.  I've pushed a [patch upstream that fixes this](https://github.com/lpereira/lwan/commit/ff6efed8531df9ebf29a779b06821848b94dbb96); I'm planning to release 0.3 soon, which will include the fix.
