From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Many packages used in computer animation industry
Date: Tue, 17 Oct 2017 12:25:43 +0000
Message-ID: <30503.c337214693@nixpkgs.nixlore.dev>
In-Reply-To: <30503@nixpkgs.nixlore.dev>
References: <30503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30503#issuecomment-337214693
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I corrected the `fetchurl` to `fetchFromGitHub` and rebuilt everything. The travis CI was also complaining about a type in `license` versus `licenses` which is now fixed.
