From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler_utils: 0.63.0 -> 0.64.0
Date: Fri, 11 May 2018 14:53:49 +0000
Message-ID: <40327.c388387907@nixpkgs.nixlore.dev>
In-Reply-To: <40327@nixpkgs.nixlore.dev>
References: <40327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40327#issuecomment-388387907
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar `texlive.bin.core` builds with `poppler_min` (which is used only by texlive) pinned to `poppler_0_61`. So I think this can be merged after all, and I will add the patch to use `poppler_0_61`.
