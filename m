From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cldoc: init at 1.9
Date: Wed, 26 Aug 2015 03:53:55 +0000
Message-ID: <9448.c134814014@nixpkgs.nixlore.dev>
In-Reply-To: <9448@nixpkgs.nixlore.dev>
References: <9448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9448#issuecomment-134814014
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so clang does provide libclang.so. But this package has python bindings and it's looking for libclang.so at runtime and not finding it. I'm not sure how to resolve this problem.
