From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: quote variables
Date: Sat, 11 Nov 2017 13:10:29 +0000
Message-ID: <31497.c343663710@nixpkgs.nixlore.dev>
In-Reply-To: <31497@nixpkgs.nixlore.dev>
References: <31497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31497#issuecomment-343663710
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be honest I didn't know about `@Q` Bash feature before, it makes many things which I have in mind simpler.

I've learnt about it not long ago; before that I'd have suggested to use `$(printf %q "$var")` which achieves the same a bit more verbosely.
