From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request `zulip` (server, not `zulip-desktop`)
Date: Tue, 13 Dec 2022 21:40:04 +0000
Message-ID: <50209.c1349778645@nixpkgs.nixlore.dev>
In-Reply-To: <50209@nixpkgs.nixlore.dev>
References: <50209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-1349778645
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, well, you’re not going to have a fun time with that. 😛

We don’t really have a package that can be installed in the normal way; we have a bunch of code that expects to run within the source tree in a particular Python environment.
