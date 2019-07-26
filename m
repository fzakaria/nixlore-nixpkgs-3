From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: C.UTF-8 locales
Date: Fri, 26 Jul 2019 16:05:48 +0000
Message-ID: <54485.c515510447@nixpkgs.nixlore.dev>
In-Reply-To: <54485@nixpkgs.nixlore.dev>
References: <54485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54485#issuecomment-515510447
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdyson37 we never had all locales enabled in glibc. There is an extra package called `glibcLocales` that contains them. I am not quite sure, why boost is crashing in your case. Something like LOCALE_ARCHIVE could be also set as part of a home-manager module in a nicer way.
