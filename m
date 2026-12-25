From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: renpy and renpyMinimal don't evaluate due to sphinx and python version mismatch
Date: Fri, 25 Dec 2026 17:41:09 +0000
Message-ID: <607240.c8072536015@nixpkgs.nixlore.dev>
In-Reply-To: <607240@nixpkgs.nixlore.dev>
References: <607240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607240#issuecomment-8072536015
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225174109.0d7hN7zLNROQY3vd3q518qKiImQrbVlDwmKMjQmJ-28@z>

For now try `renpy.override { withDoc = false; }`.
