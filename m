From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: allow adding meta info; fetchFrom*: add meta.homepage
Date: Mon, 25 May 2015 00:50:50 +0000
Message-ID: <7973.c105082477@nixpkgs.nixlore.dev>
In-Reply-To: <7973@nixpkgs.nixlore.dev>
References: <7973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7973#issuecomment-105082477
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like this just adds unnecessary abstraction and is pointless.  Why is it necessary to now specify things in two places, especially because the attribute is never used within `fetchurl`
