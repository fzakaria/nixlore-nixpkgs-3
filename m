From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git man page references files that do not exist
Date: Sat, 02 May 2020 14:48:34 +0000
Message-ID: <86022.c622965332@nixpkgs.nixlore.dev>
In-Reply-To: <86022@nixpkgs.nixlore.dev>
References: <86022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86022#issuecomment-622965332
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Interesting. I just confirmed that on my Debian system, `/usr/share/doc/git/html/user-manual.html` is referenced by the man page but doesn't exist (unless I install `git-doc`). If that's good enough for Debian, maybe I'm overreacting.
