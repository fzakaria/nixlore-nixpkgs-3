From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Awesomewm: LD_LIBRARY_PATH handed down to Subprocesses
Date: Mon, 25 Jul 2016 08:47:36 +0000
Message-ID: <14164.c234891130@nixpkgs.nixlore.dev>
In-Reply-To: <14164@nixpkgs.nixlore.dev>
References: <14164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14164#issuecomment-234891130
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat , sorry for the late reply.
i tried to use `RPATH` instead of `LD_LIBRARY_PATH` but then awesome does not boot up anymore. Any other idea how to solve this?
