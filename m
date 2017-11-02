From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 5.4.0.1 -> 5.5.0.1
Date: Thu, 02 Nov 2017 13:58:41 +0000
Message-ID: <31028.c341429218@nixpkgs.nixlore.dev>
In-Reply-To: <31028@nixpkgs.nixlore.dev>
References: <31028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31028#issuecomment-341429218
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's so:

> This license does not give you any right to, and you may not:
> iv. publish, copy, rent, lease, sell, export, import, distribute, or lend the software or the Services, unless Microsoft expressly authorizes you to do so;

https://www.microsoft.com/en-us/servicesagreement/?intsrc=client-_-linux-_-1427%2F5.5.0.1%2F-_-menu.tou&setlang=en

Nixpkgs distinguish between `unfree` and `unfreeRedistributable` licenses, you can use that to cache the latter.
