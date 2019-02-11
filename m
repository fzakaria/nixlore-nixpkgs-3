From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: don't set dontPatchELF
Date: Mon, 11 Feb 2019 20:14:30 +0000
Message-ID: <55566.c462477380@nixpkgs.nixlore.dev>
In-Reply-To: <55566@nixpkgs.nixlore.dev>
References: <55566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55566#issuecomment-462477380
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst I have no idea TBH… Didn't use it since last Wednesday, so it might have been something that changed since then - but I'm not too eager to bisect it down.

Any idea why `dontPatchELF` was set in first place? Is it only breaking some feature at runtime, or some leftovers?
