From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a better pattern for using Nixpkgs config
Date: Sun, 19 Apr 2015 09:38:18 +0000
Message-ID: <7446.c94256511@nixpkgs.nixlore.dev>
In-Reply-To: <7446@nixpkgs.nixlore.dev>
References: <7446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7446#issuecomment-94256511
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is also possible to inherit flags from dep passthru if that's what you want, 
but there's no general solution since package dependencies can come with 
different values of the same flag and it's up to you to decide if you want to 
throw an exception, fold it with and/or etc.

I was under impression that gentoo doesn't let you inherit flags, only set them 
based on package name regexp, probably because of exactly this problem.
