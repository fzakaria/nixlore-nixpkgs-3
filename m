From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add binary snapshots of GHC versions newer than 7.4.x for quicker bootstrapping
Date: Thu, 27 Oct 2016 16:23:43 +0000
Message-ID: <19926.c256695837@nixpkgs.nixlore.dev>
In-Reply-To: <19926@nixpkgs.nixlore.dev>
References: <19926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19926#issuecomment-256695837
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC 7.4.x is the latest version we have a binary snapshot of, hence that's the latest compiler we can use for bootstrapping. This is the same on all platforms. Adding binary snapshots of newer compilers is entirely feasible, it's just a boring task no-one bothered to do yet.
