From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix bazel package
Date: Tue, 28 Jul 2015 11:13:50 +0000
Message-ID: <9008.c125561861@nixpkgs.nixlore.dev>
In-Reply-To: <9008@nixpkgs.nixlore.dev>
References: <9008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9008#issuecomment-125561861
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we make openjdk the default jdk for bazel?

Sure, I don't see any reason why not. I will do this tonight (BST).

> So just set JAVA_HOME=${jdk.home} and it should work for both jdks.

Given it already works for both jdks, what benefit would we get from explicitly setting JAVA_HOME in a wrapper?
