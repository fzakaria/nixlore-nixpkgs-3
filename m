From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] greenclip: 2.0.1 -> 3.0.2
Date: Sun, 22 Jul 2018 10:59:08 +0000
Message-ID: <43891.c406857485@nixpkgs.nixlore.dev>
In-Reply-To: <43891@nixpkgs.nixlore.dev>
References: <43891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43891#issuecomment-406857485
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a different error. `wordexp-0.2.0.0` does not compile. I'd guess it has trouble coping with ghc 8.4.3. It's probably best to report that issue to upstream, too.
