From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make __DATE__/__TIME__ deterministic when NIX_ENFORCE_PURITY=1
Date: Thu, 10 Apr 2014 10:38:58 +0000
Message-ID: <2187.c40064128@nixpkgs.nixlore.dev>
In-Reply-To: <2187@nixpkgs.nixlore.dev>
References: <2187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2187#issuecomment-40064128
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to have this feature available in gcc to begin with, i.e. to create to create a patch and to submit it upstream. The advantage would be that we don't need to add `-Wno-builtin-macro-redefined` to our builds.
