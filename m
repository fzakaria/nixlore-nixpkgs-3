From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rls: fix darwin build
Date: Sun, 28 Jul 2019 07:00:20 +0000
Message-ID: <63759.c515738466@nixpkgs.nixlore.dev>
In-Reply-To: <63759@nixpkgs.nixlore.dev>
References: <63759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63759#issuecomment-515738466
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#65241 updated rls and included a partial darwin fix, but doesn't seem to be enough to actually get it to run so this PR is still relevant. I've added a quick installCheck to help catch this. Could someone ask ofborg to try building this on darwin?

rls is also currently broken on all platforms so this updates it (did we just go from rustc 1.34 -> 1.35 -> 1.36 in the span of a week?)

cc @symphorien and @dywedir
