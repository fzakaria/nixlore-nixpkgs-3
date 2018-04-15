From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncserver compilation failed
Date: Sun, 15 Apr 2018 06:29:29 +0000
Message-ID: <38830.c381383599@nixpkgs.nixlore.dev>
In-Reply-To: <38830@nixpkgs.nixlore.dev>
References: <38830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38830#issuecomment-381383599
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand him either, but this is probably what he aims to achieve.

However, that won't be enough because WSGIProxy also needs to be upgraded in https://github.com/mozilla-services/server-syncstorage/blob/149496f09b0ff8ba21cec1d107d2435cb1f584f7/setup.py#L11

@Vskilet Any progress?
