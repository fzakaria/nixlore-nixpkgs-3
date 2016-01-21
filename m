From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qutebrowser: fix youtube segfaults and certificate problems
Date: Thu, 21 Jan 2016 11:00:10 +0000
Message-ID: <12414.c173538042@nixpkgs.nixlore.dev>
In-Reply-To: <12414@nixpkgs.nixlore.dev>
References: <12414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12414#issuecomment-173538042
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those certificate problems were a bug in glib_networking: https://github.com/NixOS/nixpkgs/issues/12518#issuecomment-173531178.
