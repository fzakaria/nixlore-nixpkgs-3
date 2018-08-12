From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Backport: Disable firefox vlc 1803
Date: Sun, 12 Aug 2018 10:46:28 +0000
Message-ID: <44931.c412334248@nixpkgs.nixlore.dev>
In-Reply-To: <44931@nixpkgs.nixlore.dev>
References: <44931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44931#issuecomment-412334248
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect Mozilla specifically wanted to get rid of it in the ESR version, due to NPAPI being a security nightmare.
