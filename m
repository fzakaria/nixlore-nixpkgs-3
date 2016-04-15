From: "glaebhoerl" <glaebhoerl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust support for vimPlugins.youcompleteme
Date: Fri, 15 Apr 2016 22:58:24 +0000
Message-ID: <12330.c210675620@nixpkgs.nixlore.dev>
In-Reply-To: <12330@nixpkgs.nixlore.dev>
References: <12330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12330#issuecomment-210675620
X-GitHub-Login: glaebhoerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even after building and installing `racerd` to the location where `ycmd` is supposed to find it (`ycmd/third_party/release/racerd`), `ycmd` still doesn't see it, presumably because this is NixOS and everything only gets to see what it's supposed to see. But what's the solution? If two packages are supposed to interoperate what's the way to make one of them see the files installed by the other?
