From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium: 0.40.7 -> 0.42.1
Date: Wed, 29 Apr 2020 07:47:03 +0000
Message-ID: <86192.c621043869@nixpkgs.nixlore.dev>
In-Reply-To: <86192@nixpkgs.nixlore.dev>
References: <86192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86192#issuecomment-621043869
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the the deprecation and update should be done in two separate commits. `trilium: deprecate for trilium-desktop` and `trilium-desktop: 0.40.7 -> 0.41.6` maybe?

I split the commits. As for the commit message: trilium is currently updated as one (server and desktop) as they are built from the same source release. I'd therefore opt to keep the generic `trilium` commit message name.
