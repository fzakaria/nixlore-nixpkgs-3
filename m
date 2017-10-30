From: "adelbertc" <adelbertc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustup: patch and update
Date: Mon, 30 Oct 2017 02:54:23 +0000
Message-ID: <30941.c340330869@nixpkgs.nixlore.dev>
In-Reply-To: <30941@nixpkgs.nixlore.dev>
References: <30941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30941#issuecomment-340330869
X-GitHub-Login: adelbertc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and verified on macOS Sierra 10.12.6 ✅ 

Fixes issue I've been having on latest nixpkgs-unstable which has a pretty outdated rustup - thank you @ljli !

Seems the failing Travis Xcode build is a timeout, works fine on my machine.
