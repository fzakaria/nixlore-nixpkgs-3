From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt plugin paths handling in nixpkgs causes problems, software picking wrong plugins
Date: Wed, 14 Feb 2024 18:25:15 +0000
Message-ID: <86369.c1944371515@nixpkgs.nixlore.dev>
In-Reply-To: <86369@nixpkgs.nixlore.dev>
References: <86369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86369#issuecomment-1944371515
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This  breaks  `nix-shell -p k4dirstat` too. Unsetting `QT_PLUGIN_PATH` indeed solves the problem.
