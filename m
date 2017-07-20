From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flac123: init at 0.0.12
Date: Thu, 20 Jul 2017 17:49:54 +0000
Message-ID: <27520.c316780198@nixpkgs.nixlore.dev>
In-Reply-To: <27520@nixpkgs.nixlore.dev>
References: <27520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27520#issuecomment-316780198
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the package to all-packages.nix and used autoreconfHook instead of manually invoking autotools.
