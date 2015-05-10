From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: add 64 bit build and module
Date: Sun, 10 May 2015 13:31:55 +0000
Message-ID: <7604.c100642546@nixpkgs.nixlore.dev>
In-Reply-To: <7604@nixpkgs.nixlore.dev>
References: <7604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7604#issuecomment-100642546
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've eliminated the various wines\* packages, instead use normal package attributes and overrides. And I set wine64 and wineWow to 64bit only.
