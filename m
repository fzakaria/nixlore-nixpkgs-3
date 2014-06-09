From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Added Kochi substitute Japanese font package
Date: Mon, 09 Jun 2014 06:36:22 +0000
Message-ID: <2871.c45465077@nixpkgs.nixlore.dev>
In-Reply-To: <2871@nixpkgs.nixlore.dev>
References: <2871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2871#issuecomment-45465077
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the license is free for non-commercial use, due to the font's inclusion of naga10 glyphs. The Ubuntu package maintainer has an explanation here: https://launchpad.net/ubuntu/utopic/+source/ttf-kochi/+copyright

I changed the license to unfreeRedistributable, but really I should grab Ubuntu's version of the font, which removes the naga10 parts. I'll try and get that done tomorrow.
