From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CoreFoundation: use rpath to fix issues when using frameworks
Date: Mon, 14 Aug 2017 14:12:05 +0000
Message-ID: <27598.c322200952@nixpkgs.nixlore.dev>
In-Reply-To: <27598@nixpkgs.nixlore.dev>
References: <27598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27598#issuecomment-322200952
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 -- thanks for publishing; these changes got me unstuck by fixing a busted go1.8 binary installed from recent nixpkgs on macOS 10.12.6 earlier this weekend.
