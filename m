From: "rdnetto4" <rdnetto4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: shrink output size / closure
Date: Wed, 14 Nov 2018 04:59:01 +0000
Message-ID: <43813.c438537868@nixpkgs.nixlore.dev>
In-Reply-To: <43813@nixpkgs.nixlore.dev>
References: <43813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43813#issuecomment-438537868
X-GitHub-Login: rdnetto4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since bazel ships with a full jdk

This isn't true as of 0.19 - see the Java section of the [changelog](https://github.com/bazelbuild/bazel/blob/master/CHANGELOG.md#java).

I believe that means that this issue can be closed once we update to it.
