From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package dsymutil for darwin
Date: Thu, 02 Mar 2017 10:59:39 +0000
Message-ID: <17753.c283622979@nixpkgs.nixlore.dev>
In-Reply-To: <17753@nixpkgs.nixlore.dev>
References: <17753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17753#issuecomment-283622979
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK we disable the current impure utils like dsymutil in `binutils/default.nix`, don't we?
However, is there any temporary workaround to use the impure ones until the merge happens?
In my case, i try to build to valgrind for osx and it fails on the install-step, because it tries to dsymutil some shared libraries and the like.
