From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPlugins.pvr-hts: init at 2.1.18
Date: Fri, 04 Dec 2015 18:11:23 +0000
Message-ID: <11369.c162038316@nixpkgs.nixlore.dev>
In-Reply-To: <11369@nixpkgs.nixlore.dev>
References: <11369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11369#issuecomment-162038316
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What xorg driver are you using? A thing to check might be to revert 3e96b76 or pass the older llvm to mesa_drivers. See #11367
