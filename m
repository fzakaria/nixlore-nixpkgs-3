From: "killercup" <killercup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zola 0.9.0 doesn't build on darwin
Date: Sat, 23 Nov 2019 19:54:23 +0000
Message-ID: <72972.c557828018@nixpkgs.nixlore.dev>
In-Reply-To: <72972@nixpkgs.nixlore.dev>
References: <72972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72972#issuecomment-557828018
X-GitHub-Login: killercup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Submitted a quick fix that patches the lock file to bump sass-sys version: #73985

This fixes the build on macOS for me.
