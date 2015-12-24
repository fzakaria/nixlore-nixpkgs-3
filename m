From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rtags does not build on El Capitan
Date: Thu, 24 Dec 2015 18:50:56 +0000
Message-ID: <11789.c167149644@nixpkgs.nixlore.dev>
In-Reply-To: <11789@nixpkgs.nixlore.dev>
References: <11789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11789#issuecomment-167149644
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like it may just need to have an additional buildInput that provides whatever CoreServices is?

I wrote the rtags expression but I only have access to linux, so someone using darwin will have to fix it.
