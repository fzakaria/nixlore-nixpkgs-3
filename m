From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchutils: fix and 0.3.3 -> 0.3.4
Date: Wed, 08 Aug 2018 04:54:45 +0000
Message-ID: <38618.c411284877@nixpkgs.nixlore.dev>
In-Reply-To: <38618@nixpkgs.nixlore.dev>
References: <38618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38618#issuecomment-411284877
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, the choices are still:
- Keep a `patchutils_0_3_3` for `fetchpatch`
- Rewrite `fetchpatch` to not use `patchutils`
