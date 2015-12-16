From: "dochang" <dochang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Updates to git-crypt and LXC
Date: Wed, 16 Dec 2015 13:36:14 +0000
Message-ID: <11749.c165107726@nixpkgs.nixlore.dev>
In-Reply-To: <11749@nixpkgs.nixlore.dev>
References: <11749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11749#issuecomment-165107726
X-GitHub-Login: dochang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this patch should be committed into the upstream, like AGWA/git-crypt#73 .

We should not change the upstream behavior.  If the upstream switches to gpg2, we'll follow it.

But we should add gpg / gpg2 to the dependency list.  I'll do this once AGWA/git-crypt#73 and AGWA/git-crypt#65 are closed.
