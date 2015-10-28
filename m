From: "stillzhl" <stillzhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-gevent broken on Darwin
Date: Wed, 28 Oct 2015 06:13:40 +0000
Message-ID: <8569.c151735498@nixpkgs.nixlore.dev>
In-Reply-To: <8569@nixpkgs.nixlore.dev>
References: <8569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8569#issuecomment-151735498
X-GitHub-Login: stillzhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dmalikov try this

CFLAGS='-std=c99' pip install gevent

see https://github.com/gevent/gevent/issues/656
