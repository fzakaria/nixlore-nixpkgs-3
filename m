From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intltool: refactor
Date: Mon, 11 May 2015 08:14:34 +0000
Message-ID: <7803.c100810417@nixpkgs.nixlore.dev>
In-Reply-To: <7803@nixpkgs.nixlore.dev>
References: <7803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7803#issuecomment-100810417
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've never used it myself; I just know it exists. A few other people also have their own generic updater scripts, and there's also nixpkgs monitor.

Perhaps one day we might agree on a common metadata format for these to unify what's committed into nixpkgs, i.e. standardize format that specifies how to determine whether an update is available, e.g. skipping unstable/testing updates and verifying crypto-signatures. Then we could have reliable automatic update detection for important packages.
