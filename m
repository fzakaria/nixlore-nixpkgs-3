From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: add toposort, nixos: use toposort for fileSystems to properly support bind and move mounts
Date: Thu, 25 Aug 2016 00:54:56 +0000
Message-ID: <11484.c242252454@nixpkgs.nixlore.dev>
In-Reply-To: <11484@nixpkgs.nixlore.dev>
References: <11484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11484#issuecomment-242252454
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reviewed an updated patchset and it looks okay to me. I haven't run any tests yet.

@edolstra, do you think we need to optimize this further before a merge?

I'm going to merge in few days if everyone is okay with it, but before I'll conduct several tests with updated #17822 on top of that to ensure things are okay. Also would be nice to get more reviews -- I haven't got a close look at `toposort` and `listDfs`, assuming their correctness for now (I'll do that later).
