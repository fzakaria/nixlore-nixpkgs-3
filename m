From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler 0.61: patch against CVE-2018-13988
Date: Sat, 01 Sep 2018 20:13:29 +0000
Message-ID: <45916.c417884339@nixpkgs.nixlore.dev>
In-Reply-To: <45916@nixpkgs.nixlore.dev>
References: <45916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45916#issuecomment-417884339
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should go to staging. On master, texlive uses poppler 0.61, which I think is causing a mass rebuild here. texlive in staging uses current poppler, so this may not even be a mass rebuild relative to current staging.
