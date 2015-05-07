From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghcjs: properly wrap binaries in environment
Date: Thu, 07 May 2015 02:36:37 +0000
Message-ID: <7734.c99684229@nixpkgs.nixlore.dev>
In-Reply-To: <7734@nixpkgs.nixlore.dev>
References: <7734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7734#issuecomment-99684229
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I ended up just adding a new patch file, that way changes for ghcjs don't cause rebuilds for everyone else.
