From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fetchdir
Date: Thu, 15 Sep 2016 00:55:31 +0000
Message-ID: <18613.c247202526@nixpkgs.nixlore.dev>
In-Reply-To: <18613@nixpkgs.nixlore.dev>
References: <18613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18613#issuecomment-247202526
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fetcher almost guarantees out of date nixpkg repositories will have a broken definition.

Dou are right, I didn’t consider that. It probably also breaks if timestamps change.
I annotated the fetcher with warning messages.
