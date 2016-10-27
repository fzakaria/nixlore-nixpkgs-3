From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yices: 2.3.1 -> 2.5.1, run tests and build parallel
Date: Thu, 27 Oct 2016 08:34:41 +0000
Message-ID: <19902.c256580842@nixpkgs.nixlore.dev>
In-Reply-To: <19902@nixpkgs.nixlore.dev>
References: <19902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19902#issuecomment-256580842
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It correctly builds and passes the test suite on Darwin. You may want to generalize the `meta.platforms` value.
