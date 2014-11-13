From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmq: initial package
Date: Thu, 13 Nov 2014 11:12:04 +0000
Message-ID: <4969.c62875858@nixpkgs.nixlore.dev>
In-Reply-To: <4969@nixpkgs.nixlore.dev>
References: <4969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4969#issuecomment-62875858
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, looks like there is mix of "zmq" and "zeromq" out there. I vote for "zeromq" as that's the name of the tarball, homepage and the archlinux package. Debian has "libzmq", but that's probably because there is a libzmq.so file installed by the package.
