From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pykdtree: init at 1.3.0
Date: Sun, 03 Jun 2018 20:23:56 +0000
Message-ID: <41355.c394188703@nixpkgs.nixlore.dev>
In-Reply-To: <41355@nixpkgs.nixlore.dev>
References: <41355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41355#issuecomment-394188703
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like this needs `openmp` as an extra build input, at least on Darwin.
