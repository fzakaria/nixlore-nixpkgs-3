From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixing mit-scheme build on linux
Date: Thu, 21 Aug 2014 17:44:08 +0000
Message-ID: <3705.c52955740@nixpkgs.nixlore.dev>
In-Reply-To: <3705@nixpkgs.nixlore.dev>
References: <3705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3705#issuecomment-52955740
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the build by updating it to the latest release which contains that patch. Linux was specified as platform already, see https://github.com/NixOS/nixpkgs/blob/master/lib/platforms.nix#L4
