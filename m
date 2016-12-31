From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: use html5lib 1.0b8
Date: Sat, 31 Dec 2016 08:56:33 +0000
Message-ID: <21543.c269856296@nixpkgs.nixlore.dev>
In-Reply-To: <21543@nixpkgs.nixlore.dev>
References: <21543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21543#issuecomment-269856296
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because flexget is an application and not a library, it won't result in an increased chance of having multiple library versions in a single closure, so using older versions of html5lib and beautifulsoup is fine for now.
