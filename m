From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide options for storing secrets outside the Nix store
Date: Fri, 11 Sep 2020 06:08:28 +0000
Message-ID: <24288.c690896716@nixpkgs.nixlore.dev>
In-Reply-To: <24288@nixpkgs.nixlore.dev>
References: <24288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24288#issuecomment-690896716
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should add to this list the mpd module, which now gets the ability to store it's `password "<pwd>@permissions"` entry outside the store, at https://github.com/NixOS/nixpkgs/pull/95599 .
