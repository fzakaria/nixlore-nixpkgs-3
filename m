From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibcLocales equivalent on OSX
Date: Sat, 21 Nov 2015 07:06:33 +0000
Message-ID: <11125.c158598980@nixpkgs.nixlore.dev>
In-Reply-To: <11125@nixpkgs.nixlore.dev>
References: <11125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11125#issuecomment-158598980
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YPares The darwin locales package will be added to nixpkgs as part of the `sandbox-profiles` branch and will be available as the attrpath `darwin.locale`. The locale path will also be set in the generic preHook though so you shouldn't need to worry about it. (See https://github.com/NixOS/nixpkgs/pull/11001)
