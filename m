From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add option to skip flags for native optimizations
Date: Wed, 16 Mar 2016 04:08:18 +0000
Message-ID: <13941.c197143089@nixpkgs.nixlore.dev>
In-Reply-To: <13941@nixpkgs.nixlore.dev>
References: <13941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13941#issuecomment-197143089
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: !

If you're interested, `pkgs/tools/archivers/zpaq` also carries an ad-hoc fix for this (`-march=i686/nocona`) after I caught it generating machine-specific code. If not, I'll clean it up after/if this is merged.
