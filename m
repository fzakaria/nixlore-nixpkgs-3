From: "OkIdeal0" <OkIdeal0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: crash on some instructions involving openblas
Date: Sat, 03 Mar 2018 19:13:49 +0000
Message-ID: <36235.c370172296@nixpkgs.nixlore.dev>
In-Reply-To: <36235@nixpkgs.nixlore.dev>
References: <36235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36235#issuecomment-370172296
X-GitHub-Login: OkIdeal0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the Sage build system had the idea to use `-march=native` somewhere… I.e. the local build could work.

You were right. A local build works fine. Thanks for the help.
