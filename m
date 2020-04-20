From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.compiler-rt does not compile on i686
Date: Mon, 20 Apr 2020 18:23:46 +0000
Message-ID: <85622.c616729681@nixpkgs.nixlore.dev>
In-Reply-To: <85622@nixpkgs.nixlore.dev>
References: <85622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85622#issuecomment-616729681
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is native linux i868? Interesting, it is deciding to build nothing but headers, and then only the dev output is present. I am curious what it decided to build before that filled `out`.
