From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Subdownloader
Date: Sun, 25 Jan 2015 07:45:34 +0000
Message-ID: <5667.c71358478@nixpkgs.nixlore.dev>
In-Reply-To: <5667@nixpkgs.nixlore.dev>
References: <5667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5667#issuecomment-71358478
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand what that implies to this PR.

I would merge it, but I just noticed that the subdownloader package provides `$out/bin/run.py` as the main executable. That's really ugly!
