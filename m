From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recode-3.7-git
Date: Wed, 06 Mar 2013 09:12:01 +0000
Message-ID: <354.c14489347@nixpkgs.nixlore.dev>
In-Reply-To: <354@nixpkgs.nixlore.dev>
References: <354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354#issuecomment-14489347
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The testsuite locally compiles a python module, and the testsuite is run before the package is installed. I set a rpath in the `checkFlagsArray` to the local library.
