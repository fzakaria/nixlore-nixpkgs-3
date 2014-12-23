From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic: fix sha256
Date: Tue, 23 Dec 2014 23:17:04 +0000
Message-ID: <5429.c68009348@nixpkgs.nixlore.dev>
In-Reply-To: <5429@nixpkgs.nixlore.dev>
References: <5429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5429#issuecomment-68009348
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder why the hash changed. IIRC it did work a few days ago. Are these tarballs generated on-demand? (And thus needing `fetchFromGithub` to be deterministic?)
