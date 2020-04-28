From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium: 0.40.7 -> 0.42.1
Date: Tue, 28 Apr 2020 22:04:53 +0000
Message-ID: <86192.r402244788@nixpkgs.nixlore.dev>
In-Reply-To: <86192@nixpkgs.nixlore.dev>
References: <86192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86192#pullrequestreview-402244788
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think the the deprecation and update should be done in two separate commits. `trilium: deprecate for trilium-desktop` and `trilium-desktop: 0.40.7 -> 0.41.6` maybe?

EDIT: As noted below, since both packages are updated in tandem, `trilium: 0.40.7 -> 0.41.6` is the correct commit message.
