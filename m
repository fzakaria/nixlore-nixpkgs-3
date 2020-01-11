From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.{armv7l-hf,aarch64}-multiplatform.glibc fails to build
Date: Sat, 11 Jan 2020 10:02:21 +0000
Message-ID: <77504.c573302227@nixpkgs.nixlore.dev>
In-Reply-To: <77504@nixpkgs.nixlore.dev>
References: <77504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77504#issuecomment-573302227
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be caused by `8f729c0070ec3f78edadeaebcbd110257fe4577e`, at least it seems to have worked with the commit before that.

cc @globin @fpletz @Ma27
