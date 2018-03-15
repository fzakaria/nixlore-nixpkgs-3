From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM-based cross compilation
Date: Thu, 15 Mar 2018 16:55:14 +0000
Message-ID: <36867.c373447582@nixpkgs.nixlore.dev>
In-Reply-To: <36867@nixpkgs.nixlore.dev>
References: <36867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36867#issuecomment-373447582
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eternaleye Today, compiler and libc++ choices don't require a different platform name, but they could. libc ones do with `-musl` vs `-gnu`, for example, and in any event, the hashes will reflect the change like any other dependency change.
