From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] treewide: Properly depend on autoreconfHook and pkg-config
Date: Sun, 08 Oct 2017 09:04:25 +0000
Message-ID: <29039.c334992956@nixpkgs.nixlore.dev>
In-Reply-To: <29039@nixpkgs.nixlore.dev>
References: <29039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29039#issuecomment-334992956
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for "unlikely to break anything", I've spent a few hours fixing regressions from this.  I think most changes with large "code churn" have a breaking potential.
