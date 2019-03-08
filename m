From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] fix buildbot
Date: Fri, 08 Mar 2019 15:04:22 +0000
Message-ID: <56447.c470958850@nixpkgs.nixlore.dev>
In-Reply-To: <56447@nixpkgs.nixlore.dev>
References: <56447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56447#issuecomment-470958850
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so this means that `sqlalchemy_migrate` in version 0.12.0 looks fine up until now. 0.11.0 tests only broke once (hence "random fail" i guess) in october 2018. TBH i really do not know what happened in this build with the shutil thingy.
