From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: fix widevine
Date: Sat, 14 Sep 2019 12:44:16 +0000
Message-ID: <60833.c531476868@nixpkgs.nixlore.dev>
In-Reply-To: <60833@nixpkgs.nixlore.dev>
References: <60833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60833#issuecomment-531476868
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I backported this to 19.09 https://github.com/NixOS/nixpkgs/commit/d1cd6f8db3eaf6f282989820252ded3091638174

The approach looks good to me and this has been a long-standing problem. I think it's worth pushing out for this release.
