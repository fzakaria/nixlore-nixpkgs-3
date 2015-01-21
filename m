From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adds Coq contribs
Date: Wed, 21 Jan 2015 18:51:42 +0000
Message-ID: <5242.c70897427@nixpkgs.nixlore.dev>
In-Reply-To: <5242@nixpkgs.nixlore.dev>
References: <5242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5242#issuecomment-70897427
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl: as a work-around, you can do it without `nix-prefetch-zip`: just put in `fetchzip` with any valid hashes (incorrect ones), and then try to build. It will tell you the correct hashes when the build fails.
