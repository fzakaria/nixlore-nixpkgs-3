From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pweave: init at 0.25
Date: Wed, 04 May 2016 19:23:36 +0000
Message-ID: <15220.c216973269@nixpkgs.nixlore.dev>
In-Reply-To: <15220@nixpkgs.nixlore.dev>
References: <15220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15220#issuecomment-216973269
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is something wrong happening with tornado, kqueue is a BSD syscall, it should have selected epoll on the linux target.

https://travis-ci.org/NixOS/nixpkgs/builds/127829012#L7296
