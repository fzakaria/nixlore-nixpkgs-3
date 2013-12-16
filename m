From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2 without python: Add "--with-python=no" to configure flags on all systems
Date: Mon, 16 Dec 2013 20:33:17 +0000
Message-ID: <1390.c30697626@nixpkgs.nixlore.dev>
In-Reply-To: <1390@nixpkgs.nixlore.dev>
References: <1390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1390#issuecomment-30697626
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch causes massive re-builds because libxml2 is such a central library. Merging this into `master` is something I'd rather avoid. I'll push the patch to `stdenv-updates` in a moment.
