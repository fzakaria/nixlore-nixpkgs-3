From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix icc profile validation
Date: Fri, 05 Oct 2018 06:48:03 +0000
Message-ID: <47903.c427263335@nixpkgs.nixlore.dev>
In-Reply-To: <47903@nixpkgs.nixlore.dev>
References: <47903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47903#issuecomment-427263335
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't check whether unstable is affected too, as switching there took to long for me (but guess it is).

As there are some scary fixes on master anyhow, I assume we should bump to 9.26 as soon as it's released on both channels anyhow, but I didn't want to introduce a printing regression in 18.09
