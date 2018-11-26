From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make the nixpkgs symlink permanent
Date: Mon, 26 Nov 2018 10:19:24 +0000
Message-ID: <51026.c441587987@nixpkgs.nixlore.dev>
In-Reply-To: <51026@nixpkgs.nixlore.dev>
References: <51026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51026#issuecomment-441587987
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That way even a git checkout will work the same way.

Well, the `nixpkgs` hack is only necessary because the NixOS channel is called `nixos` rather than `nixpkgs`. It's not needed in other contexts (e.g. when you do `-I nixpkgs=/my/git`).
