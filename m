From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services.nsd.zones.<name>.data: Do not interpret '$' sign.
Date: Thu, 12 Nov 2015 18:54:13 +0000
Message-ID: <9284.c156200502@nixpkgs.nixlore.dev>
In-Reply-To: <9284@nixpkgs.nixlore.dev>
References: <9284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9284#issuecomment-156200502
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp I have included your patch in this pull request: https://github.com/NixOS/nixpkgs/pull/10991

With this new patch NSD will check its config/zone files before starting. This pull request can be closed in favor of the new one.

Oh, I have just noticed that my pull does not include your second commit (looks like I have checked out the wrong branch version).

Update: I have just added it.
