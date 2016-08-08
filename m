From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Division of packages outputs
Date: Mon, 08 Aug 2016 14:29:07 +0000
Message-ID: <17593.c238255126@nixpkgs.nixlore.dev>
In-Reply-To: <17593@nixpkgs.nixlore.dev>
References: <17593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17593#issuecomment-238255126
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps you want `lib.getDev` and `lib.getOutput` in general (that said it's not really convenient to use it instead of `.dev` everywhere -- there were talks of making `.dev`, `.bin` and others present in all packages and point to the real output but no code).
