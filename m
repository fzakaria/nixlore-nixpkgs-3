From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.nix is not building
Date: Tue, 14 May 2019 18:55:41 +0000
Message-ID: <56106.c492364910@nixpkgs.nixlore.dev>
In-Reply-To: <56106@nixpkgs.nixlore.dev>
References: <56106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56106#issuecomment-492364910
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we just need to set `-DBUILD_TESTING=OFF`?

This doesn't work with the version currently in nixpkgs, because it's added only in this commit:

https://github.com/awslabs/aws-c-common/commit/a972c5c03298b0ebe0b0e4503e0fbe89b0b05e48

which also mentions

> * Conditional stack traces
