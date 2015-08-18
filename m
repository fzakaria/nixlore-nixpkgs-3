From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: patch to (optionally) hide programme paths
Date: Tue, 18 Aug 2015 07:24:14 +0000
Message-ID: <9307.c132100769@nixpkgs.nixlore.dev>
In-Reply-To: <9307@nixpkgs.nixlore.dev>
References: <9307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9307#issuecomment-132100769
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And how would we switch the version to 1.1 when htop is upgraded and the patch is included / applied on top, if the version scheme is different?

Honestly, I would prefer us to default to the release version in Nixpkgs, and make a package option to switch to a different source.
