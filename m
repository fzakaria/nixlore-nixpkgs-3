From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rspamd: add hyperscan, drop obsoleted dependencies
Date: Thu, 08 Nov 2018 22:06:59 +0000
Message-ID: <49915.c437173430@nixpkgs.nixlore.dev>
In-Reply-To: <49915@nixpkgs.nixlore.dev>
References: <49915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49915#issuecomment-437173430
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 hyperscan build timed out. Probably we can set it `off` by default -- is useful optimization on high volumes, but can take hours to build (although it depends on cmake and boost only, and shouldn't rebuild often)
