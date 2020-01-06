From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeKernelHeaders: expose via passthru, support kernel 5.3 and newer
Date: Mon, 06 Jan 2020 18:07:42 +0000
Message-ID: <77103.c571245347@nixpkgs.nixlore.dev>
In-Reply-To: <77103@nixpkgs.nixlore.dev>
References: <77103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77103#issuecomment-571245347
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it would be good to make this function public, however, we should avoid adding more functions to the top-level; it's really intended only for packages and package sets.
