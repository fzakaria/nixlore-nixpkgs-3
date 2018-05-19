From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver: indexing doesn't work
Date: Sat, 19 May 2018 07:51:46 +0000
Message-ID: <40589.c390387409@nixpkgs.nixlore.dev>
In-Reply-To: <40589@nixpkgs.nixlore.dev>
References: <40589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40589#issuecomment-390387409
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could reproduce the problem. I copied the solution from the Arch package, just disabling image/video support seems to do the trick. Patch:

https://github.com/NixOS/nixpkgs/compare/master...phile314:slimserver-fix

Could you try out if the fix solves the problem?
