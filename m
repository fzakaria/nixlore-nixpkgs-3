From: "jhrr" <jhrr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobjectIntrospection: fix darwin build
Date: Wed, 23 Mar 2016 17:23:35 +0000
Message-ID: <14134.c200450379@nixpkgs.nixlore.dev>
In-Reply-To: <14134@nixpkgs.nixlore.dev>
References: <14134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14134#issuecomment-200450379
X-GitHub-Login: jhrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryanartecona Ah, yes updating the channel has sorted it for Racket, excellent. 

I was a bit confused because I do have a local nixpkgs checked out and synced and I did succeed earlier in installing a package that was also blocked by this otool issue, so I was doubly confused to see it crop up again. Is this maybe because the package I successfully installed was not in the upstream pre-built cache and so was built from the local source definitions, but Racket is cached, hence the channel update now working? Maybe I just have my local repo set up incorrectly then and need to attend to that.

Thanks very much indeed though!
