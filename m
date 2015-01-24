From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update pew to 0.1.14
Date: Sat, 24 Jan 2015 19:00:13 +0000
Message-ID: <5876.c71332314@nixpkgs.nixlore.dev>
In-Reply-To: <5876@nixpkgs.nixlore.dev>
References: <5876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5876#issuecomment-71332314
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because when pypy with py3.4 source compatibility will be packaged/released the expression won't make it available (my travisCI builds are already testing it successfully on Pypy3)

Also: as mentioned, `pythonVersion` ought to be available for every interpreter

And using `pythonAtLeast/pythonOlder` is just cleaner if all you want to do is just to specify a range of versions
