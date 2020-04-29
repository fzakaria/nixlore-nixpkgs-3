From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] staging: revert the binutils bump
Date: Wed, 29 Apr 2020 16:19:03 +0000
Message-ID: <86324.c621316160@nixpkgs.nixlore.dev>
In-Reply-To: <86324@nixpkgs.nixlore.dev>
References: <86324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86324#issuecomment-621316160
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I would prefer if instead we just added `ac_cv_func_lchmod=no` to stdenv on Linux with glibc, as I think that's the only place it applies and should apply everywhere.
