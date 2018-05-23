From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ipfs: Add option to disable local port scanning for ipfs daemon
Date: Wed, 23 May 2018 09:11:50 +0000
Message-ID: <40879.r122495651@nixpkgs.nixlore.dev>
In-Reply-To: <40879@nixpkgs.nixlore.dev>
References: <40879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40879#pullrequestreview-122495651
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I suggest this phrasing for the first paragraph:

> Whether to enable local discovery for the ipfs daemon. This will allow ipfs to scan ports on your local network. Some hosting services will ban you if you do this.

For the second paragraph, can you expand on what this means? It's not clear to me whether this means that I'd have to manually take action on some of the files in the dataDir.
