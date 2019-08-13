From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Issue 61250 coreutils disable test on musl
Date: Tue, 13 Aug 2019 02:11:29 +0000
Message-ID: <61471.c520661164@nixpkgs.nixlore.dev>
In-Reply-To: <61471@nixpkgs.nixlore.dev>
References: <61471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61471#issuecomment-520661164
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build pkgsMusl.coreutils

(I got `building of '/...-gcc-7.4.0.drv' timed out after 3600 seconds`, and @samueldr explained the timeout is for the whole build)
