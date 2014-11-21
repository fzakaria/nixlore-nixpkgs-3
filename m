From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blitz: New package, version 0.10
Date: Fri, 21 Nov 2014 08:52:46 +0000
Message-ID: <5062.c63941654@nixpkgs.nixlore.dev>
In-Reply-To: <5062@nixpkgs.nixlore.dev>
References: <5062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5062#issuecomment-63941654
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The expression looks good and builds fine for me (chrooted NixOS). I suspect the travis builds are not chrooted, which can cause problems.

Do you plan to submit something that depends on it? When things are not regularly built by Hydra, they tend to break in time without people noticing.
