From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio-dlna
Date: Wed, 21 Feb 2018 08:43:56 +0000
Message-ID: <35245.r98109834@nixpkgs.nixlore.dev>
In-Reply-To: <35245@nixpkgs.nixlore.dev>
References: <35245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35245#pullrequestreview-98109834
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think pulseaudio-dlna has no tests, does it? If it doesn't, you should set `doCheck = false` and add a comment.
