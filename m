From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Some cc-wrapper changes to better support darwin and clang
Date: Mon, 09 Feb 2015 01:02:11 +0000
Message-ID: <6237.c73444179@nixpkgs.nixlore.dev>
In-Reply-To: <6237@nixpkgs.nixlore.dev>
References: <6237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6237#issuecomment-73444179
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gridaphobe Sure, but that's not how it's actually used. Instead we just dump a bunch of stuff in staging and then merge at some vague point in the future. I don't think it's very common that a lot of stdenv-changing things pile up at once, and I think it's fine to do things like base one PR off of another in those limited cases.
