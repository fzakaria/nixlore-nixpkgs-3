From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make mkDerivation lazier
Date: Tue, 17 Nov 2015 16:19:56 +0000
Message-ID: <11094.c157418835@nixpkgs.nixlore.dev>
In-Reply-To: <11094@nixpkgs.nixlore.dev>
References: <11094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11094#issuecomment-157418835
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch causes no mass-rebuild, fortunately; no store paths seem affected.
