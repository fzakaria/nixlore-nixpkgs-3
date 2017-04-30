From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 3.1.2.1 -> 3.1.3
Date: Sun, 30 Apr 2017 11:45:21 +0000
Message-ID: <25302.c298227436@nixpkgs.nixlore.dev>
In-Reply-To: <25302@nixpkgs.nixlore.dev>
References: <25302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25302#issuecomment-298227436
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. Tarballs tend to be faster do download, easier to verify signatures, and they often contain additional pre-generated stuff.  (The last point is probably invalid for krita, but e.g. for autotools-based packages it means you don't need to have autotools in build inputs.)

Seems OK to me (builds and runs).
