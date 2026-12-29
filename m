From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-apple-macros: 1.4.1 -> 1.5.0
Date: Tue, 29 Dec 2026 13:53:56 +0000
Message-ID: <606792.c8187782775@nixpkgs.nixlore.dev>
In-Reply-To: <606792@nixpkgs.nixlore.dev>
References: <606792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606792#issuecomment-8187782775
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @reckenrode indeed, you should be good to exclude FoundationMacros on Darwin hosts. Think they’re still needed on Linux for the xtool derivation.

It makes me wonder if we should move the toolchain macros to the `dev` output of the stdlib. 🤔
