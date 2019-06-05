From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icu: 59 -> 64
Date: Wed, 05 Jun 2019 21:20:17 +0000
Message-ID: <60250.c499259963@nixpkgs.nixlore.dev>
In-Reply-To: <60250@nixpkgs.nixlore.dev>
References: <60250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60250#issuecomment-499259963
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to fix a few regressions quickly.  PyICU is the only remaining problem I know about; there the compile flags isn't respected I suspect.
