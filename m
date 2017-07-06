From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document usage and purpose of (propagated)nativeBuildInputs in nixpkgs manual
Date: Thu, 06 Jul 2017 20:45:51 +0000
Message-ID: <1915.c313514338@nixpkgs.nixlore.dev>
In-Reply-To: <1915@nixpkgs.nixlore.dev>
References: <1915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1915#issuecomment-313514338
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fare mmm do you have something in mind?

1. I think I have a pretty good theory of that
2. Why do I need to specify that paths are equal?
3. I don't see much cost of being optimistic whether cross compilation will work while we don't regularly test.

Packages can always `assert hostPlatform == buildPlatform; ...`.
