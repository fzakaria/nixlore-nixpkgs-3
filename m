From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disable travis [take 526]
Date: Tue, 14 Mar 2017 14:44:50 +0000
Message-ID: <23887.c286443240@nixpkgs.nixlore.dev>
In-Reply-To: <23887@nixpkgs.nixlore.dev>
References: <23887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23887#issuecomment-286443240
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It happens on stdenv rebuild. Our documentation depends on pandoc, which takes ages to build and travis-ci can't handle it.
