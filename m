From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: update 2.10.2 -> 2.11.1
Date: Sat, 18 Oct 2014 18:59:39 +0000
Message-ID: <4410.c59625623@nixpkgs.nixlore.dev>
In-Reply-To: <4410@nixpkgs.nixlore.dev>
References: <4410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4410#issuecomment-59625623
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah that's nice, I overlooked that. Will update the branch :)

On Sat, Oct 18, 2014 at 6:10 PM, Vladimír Čunát notifications@github.com
wrote:

> Not only. The configure scripts takes --with-default-fonts and defines
> its $default_fonts variable, which is injected into the build enviroment
> as $FC_DEFAULT_FONTS. That one is picked up by makefiles and defined as a
> preprocessor symbol FC_DEFAULT_FONTS that is _also_ used in ./src/fcinit.c,
> function FcInitFallbackConfig, to try after loading config fails.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4410#issuecomment-59619966.

## 

www.debian.org - The Universal Operating System
