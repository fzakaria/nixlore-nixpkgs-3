From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to replace musl used as GCC as libc by overlay
Date: Wed, 31 Oct 2018 03:56:02 +0000
Message-ID: <40779.c434552697@nixpkgs.nixlore.dev>
In-Reply-To: <40779@nixpkgs.nixlore.dev>
References: <40779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40779#issuecomment-434552697
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as a dupe of #26004. Basically, you can't treat libc as a normal library.
