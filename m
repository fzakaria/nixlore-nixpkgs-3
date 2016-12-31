From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: use html5lib 1.0b8
Date: Sat, 31 Dec 2016 08:23:50 +0000
Message-ID: <21543.c269855391@nixpkgs.nixlore.dev>
In-Reply-To: <21543@nixpkgs.nixlore.dev>
References: <21543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21543#issuecomment-269855391
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your PR. Due to the fallout of the html5lib update I plan to revert it and related changes; having multiple versions of Python libraries in Nixpkgs is going to cause trouble. Therefore I am closing this.
