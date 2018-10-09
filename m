From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: integrate a new CoreFoundation
Date: Tue, 09 Oct 2018 18:46:45 +0000
Message-ID: <46704.c428306336@nixpkgs.nixlore.dev>
In-Reply-To: <46704@nixpkgs.nixlore.dev>
References: <46704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46704#issuecomment-428306336
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's also an issue with wxmac (`CFURLGetFSRef`) https://hydra.nixos.org/build/82300955. It sounds familiar, but I can't remember if it's something you already knew about or fixed in another build.
