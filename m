From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/azure: improve azure module, add new maintainer scripts/examples/demo
Date: Sun, 29 Mar 2020 20:52:32 +0000
Message-ID: <78827.c605699687@nixpkgs.nixlore.dev>
In-Reply-To: <78827@nixpkgs.nixlore.dev>
References: <78827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78827#issuecomment-605699687
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's my take. I've written the storage account management code many times and worked relatively hard to figure out the undocumented-yet-publicly-available APIs in order to remove that goop from this version of this PR - storage accounts are slow, take multiple steps to create, have annoying, asinine naming requirements, and, in this scenario, are only necessary because ... well... it's Azure.

Agreed
