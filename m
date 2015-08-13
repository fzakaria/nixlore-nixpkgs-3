From: "hotpxl" <hotpxl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC and Clang include paths missing
Date: Thu, 13 Aug 2015 09:22:06 +0000
Message-ID: <9230.c130588712@nixpkgs.nixlore.dev>
In-Reply-To: <9230@nixpkgs.nixlore.dev>
References: <9230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9230#issuecomment-130588712
X-GitHub-Login: hotpxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation. I got a second question that `nixpkgs.gcc5 (gcc-wrapper-5.2.0)` would automatically "upgrade" to `nixpkgs.gcc (gcc-wrapper-4.9.3)` if not set flag keep. But it's actually downgrading. I wonder how to prevent this from happening (besides setting adhoc flag).
