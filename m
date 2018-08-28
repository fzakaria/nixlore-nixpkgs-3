From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coreutils: use openssl for faster *sum tools
Date: Tue, 28 Aug 2018 07:43:39 +0000
Message-ID: <44937.c416483758@nixpkgs.nixlore.dev>
In-Reply-To: <44937@nixpkgs.nixlore.dev>
References: <44937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44937#issuecomment-416483758
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, that also sounds a nice way.

I didn't mean to suggest to give up on the speed increase.  The checksumming tools seem rather unlikely to be used much during build, so that's why I first considered that approach.  For multiple tools it seems that the optimal configuration for builds and "other" usage differs ("other" = typically system envs, interactive usage, etc.)
