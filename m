From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 28 Dec 2018 22:26:08 +0000
Message-ID: <44086.c450437045@nixpkgs.nixlore.dev>
In-Reply-To: <44086@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#issuecomment-450437045
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm confident this will be my last review

I appreciate all your feedback! So keep it comin', even if related to minor or cosmetic stuff.

https://github.com/NixOS/nixpkgs/pull/44086/commits/e15727162ee3347d9099ed933c590c9de19991, (fixedup by https://github.com/NixOS/nixpkgs/pull/44086/commits/96c817e6204e10e9091fd025934b6017ff4124fa) is a requisite of `django_extensions`. If patching Django globally is too intrusive, I'll apply the patches locally for Paperless.

I've removed the `autoSetupDB` option and moved its description to `enable`: https://github.com/NixOS/nixpkgs/pull/44086/commits/ff00d1123bf62547073141af77fc8368359ad9b5.

@GrahamcOfBorg test paperless
