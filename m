From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: add a debug-output to a few packages
Date: Tue, 24 Mar 2020 01:20:42 +0000
Message-ID: <80751.c602949074@nixpkgs.nixlore.dev>
In-Reply-To: <80751@nixpkgs.nixlore.dev>
References: <80751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80751#issuecomment-602949074
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think Eelco’s point was that the storage requirements would outweigh costs of occasional rebuilding of leaf packages. Especially since the cache keeps build artefacts indefinitely.

Estimates are in the thread: https://github.com/NixOS/nixpkgs/issues/18530#issuecomment-469053062
