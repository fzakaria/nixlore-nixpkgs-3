From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkfontscale: 1.1.3 -> 1.2.0
Date: Thu, 07 Mar 2019 21:04:33 +0000
Message-ID: <56754.c470693411@nixpkgs.nixlore.dev>
In-Reply-To: <56754@nixpkgs.nixlore.dev>
References: <56754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56754#issuecomment-470693411
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From release notes, this now include `mkfontdir` which is no longer shipped as a separate package.

We should change our code to reflect this (add a compatibility alias?)!
