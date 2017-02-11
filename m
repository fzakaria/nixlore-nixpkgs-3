From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: add icu support
Date: Sat, 11 Feb 2017 09:35:54 +0000
Message-ID: <22649.c279132806@nixpkgs.nixlore.dev>
In-Reply-To: <22649@nixpkgs.nixlore.dev>
References: <22649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22649#issuecomment-279132806
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   I think the best practice is here, put in only what you need, and
>   everything else is optional.

It's always a trade-off between size and functionality. If we could do
something like a list of libraries that should always be included by
other packages, that would remove some ambiguity.

>   If someone needs xmllint with ICU support they can build a version of
>   libxml2 that has it. Therefore I suggest you make it an optional feature.

Sure.

>   Please rebase your work to staging.

Sure, why?
