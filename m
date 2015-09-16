From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavpack: disabled asm for Darwin
Date: Wed, 16 Sep 2015 04:21:39 +0000
Message-ID: <9852.c140622936@nixpkgs.nixlore.dev>
In-Reply-To: <9852@nixpkgs.nixlore.dev>
References: <9852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9852#issuecomment-140622936
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taku0 
If it is an issue with clang use `stdenv.cc.isClang`, not `isDarwin`
