From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-make: init at 0.17.1
Date: Thu, 11 Apr 2019 18:19:30 +0000
Message-ID: <59302.c482239914@nixpkgs.nixlore.dev>
In-Reply-To: <59302@nixpkgs.nixlore.dev>
References: <59302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59302#issuecomment-482239914
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pSub Thanks for the review!
Some tests fail because they need network access.
However, Travis ensures a proper build.
See also: https://travis-ci.org/sagiegurari/cargo-make/builds/515874289
