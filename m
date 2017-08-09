From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-setup: use `set -u`
Date: Wed, 09 Aug 2017 21:32:42 +0000
Message-ID: <28057.c321387468@nixpkgs.nixlore.dev>
In-Reply-To: <28057@nixpkgs.nixlore.dev>
References: <28057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28057#issuecomment-321387468
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej BTW, I'd love to get rid of the redundancy between `_eval` and `_callImplicitHook`, or even better get rid of the latter altogether, but I couldn't come up with a way after much thinking about it in the morning.
