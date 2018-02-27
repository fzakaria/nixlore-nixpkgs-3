From: "taketwo" <taketwo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdas: 0.4.4 -> 0.4.5
Date: Tue, 27 Feb 2018 15:59:05 +0000
Message-ID: <35876.c368927493@nixpkgs.nixlore.dev>
In-Reply-To: <35876@nixpkgs.nixlore.dev>
References: <35876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35876#issuecomment-368927493
X-GitHub-Login: taketwo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I can confirm that what was produced in the `result` directory has correct version and actually works as expected.

What is the right way to clean up after this test? During build it pulled a bunch of packages. Also I see that `result` is actually a symlink to a directory under `/nix/store/`. Should it be deleted?
