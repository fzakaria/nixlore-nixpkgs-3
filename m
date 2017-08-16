From: "rybern" <rybern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poretools: init at 0.6.0
Date: Wed, 16 Aug 2017 18:40:20 +0000
Message-ID: <28320.c322862270@nixpkgs.nixlore.dev>
In-Reply-To: <28320@nixpkgs.nixlore.dev>
References: <28320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28320#issuecomment-322862270
X-GitHub-Login: rybern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it failed on MacOS with this log (hit "Raw log" to see the whole thing): https://travis-ci.org/NixOS/nixpkgs/jobs/265234938

I have no idea how to fix this - it looks like clang is in an infinite warning loop? wat
