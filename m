From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lgi: Fix cairo bindings search path
Date: Sun, 04 Feb 2018 10:44:22 +0000
Message-ID: <34584.c362897590@nixpkgs.nixlore.dev>
In-Reply-To: <34584@nixpkgs.nixlore.dev>
References: <34584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34584#issuecomment-362897590
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had noticed you author most of recent commits there, so let's use this now, and we can improve later in case you decide so upstream.

`fetchpatch` does normalization of the patch to avoid most changes due to them being dynamically generated.  I'll improve the manual section; thanks for pointing it out.
