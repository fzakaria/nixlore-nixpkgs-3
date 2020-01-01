From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: Fix hie-bios test suite
Date: Wed, 01 Jan 2020 15:23:14 +0000
Message-ID: <75869.c570061297@nixpkgs.nixlore.dev>
In-Reply-To: <75869@nixpkgs.nixlore.dev>
References: <75869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75869#issuecomment-570061297
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ I guess we need to `mkdir` them before the `checkPhase`? I'm not sure where to do that.

~~~
preCheck = "HOME=$PWD/tmp-home-dir"
~~~

might work.
