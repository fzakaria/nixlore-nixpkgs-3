From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjre on Darwin points at missing libraries
Date: Wed, 15 Oct 2014 07:24:04 +0000
Message-ID: <4523.c59167301@nixpkgs.nixlore.dev>
In-Reply-To: <4523@nixpkgs.nixlore.dev>
References: <4523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4523#issuecomment-59167301
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building openjdk from source on Darwin a while back, but it was hard with gcc. Now that we're using clang (on the darwin-clang-stdenv branch), I could give it another try.
