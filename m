From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] firefox, firefox-bin: 59.0.2 -> 59.0.3, firefox-esr: 2.7.3esr -> 52.7.4esr
Date: Sun, 06 May 2018 08:59:29 +0000
Message-ID: <40006.c386864614@nixpkgs.nixlore.dev>
In-Reply-To: <40006@nixpkgs.nixlore.dev>
References: <40006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40006#issuecomment-386864614
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at download links at https://hg.mozilla.org/releases/mozilla-release/rev/FIREFOX_59_0_3_RELEASE , I thought the tarball is a _dynamically_ generated one and thought we would better switch to `fetchzip` to avoid hash changes.  But I tried to re-fetch the 59.0 tarball, and the hash matched as we had it in nixpkgs, so maybe it was just some kind of "random" failure...
