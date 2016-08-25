From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape: fix on darwin (fixes #15768)
Date: Thu, 25 Aug 2016 13:36:32 +0000
Message-ID: <17962.c242388418@nixpkgs.nixlore.dev>
In-Reply-To: <17962@nixpkgs.nixlore.dev>
References: <17962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17962#issuecomment-242388418
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will use `fetchpatch` instead of `fetchurl`.

However, I don’t know how to properly add this patch to the `patches` list: the default `patchPhase` calls `patch` with `-p 1` as argument whereas we need `-p 0`.

I don’t understand your remark about “told me it has nothing to do”: who is “it”? Sorry.
