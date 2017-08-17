From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: use requireFile instead of fetchurl
Date: Thu, 17 Aug 2017 05:19:49 +0000
Message-ID: <28330.c322971448@nixpkgs.nixlore.dev>
In-Reply-To: <28330@nixpkgs.nixlore.dev>
References: <28330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28330#issuecomment-322971448
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, the `DisplayLinkManager` binary seems to be segfaulting. However, this is probably not related to changing the source of the package. Will open separate issue if this is merged.
