From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swig: support for OS X
Date: Wed, 14 May 2014 21:23:26 +0000
Message-ID: <2636.c43139536@nixpkgs.nixlore.dev>
In-Reply-To: <2636@nixpkgs.nixlore.dev>
References: <2636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2636#issuecomment-43139536
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO, we should _extend_ `platforms` with the platforms we know the package supports (because we tested it), rather than remove that meta data all together.
