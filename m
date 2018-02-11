From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.maintainers: maintainer is now a set
Date: Sun, 11 Feb 2018 13:52:27 +0000
Message-ID: <34842.c364753179@nixpkgs.nixlore.dev>
In-Reply-To: <34842@nixpkgs.nixlore.dev>
References: <34842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34842#issuecomment-364753179
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] fix meta-checking

... but I'm personally not yet sure that this is a good approach.  For example, we're growing per-package resources needed for evaluation all the time, and growing the number of packages as well.  Evaluation is something we do really often, even if it's typically partial.
