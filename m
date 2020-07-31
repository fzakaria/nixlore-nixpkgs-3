From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-fhs-userenv: change to using bubblewrap over chrootenv
Date: Fri, 31 Jul 2020 10:53:03 +0000
Message-ID: <55973.c667061651@nixpkgs.nixlore.dev>
In-Reply-To: <55973@nixpkgs.nixlore.dev>
References: <55973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55973#issuecomment-667061651
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice!

* I like removing our dependency on that small custom C program
* needs a simple rebase (did it in https://github.com/raboof/nixpkgs/pull/new/chrootenv-2-bwrap)
* tested, verified it indeed works for my use cases (building things with sbt-protoc, building noisemaker)

(I don't really feel qualified to review the rest so this is just a comment ;) )
