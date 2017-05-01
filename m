From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix parsing @args.rsp compiler arguments
Date: Mon, 01 May 2017 17:20:24 +0000
Message-ID: <25205.c298378798@nixpkgs.nixlore.dev>
In-Reply-To: <25205@nixpkgs.nixlore.dev>
References: <25205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25205#issuecomment-298378798
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>On my machine this 1KB file is parsed in 0.13 seconds.

Ah well, that may be beatable with `eval "$(./parser test.rsp)"` but not worth the effort.
