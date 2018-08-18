From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: set broadcast address
Date: Sat, 18 Aug 2018 15:13:35 +0000
Message-ID: <45003.c414064756@nixpkgs.nixlore.dev>
In-Reply-To: <45003@nixpkgs.nixlore.dev>
References: <45003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45003#issuecomment-414064756
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would make this `nullOr` and use `optionalString` there. This way nothing changes unless you will it to.

I wonder what @wkennington @tstrobel @rnhmjoj from git blame think.
