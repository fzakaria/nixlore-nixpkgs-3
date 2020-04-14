From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] C++ compilers: Be sane with standard libraries
Date: Tue, 14 Apr 2020 21:53:15 +0000
Message-ID: <85189.c613700132@nixpkgs.nixlore.dev>
In-Reply-To: <85189@nixpkgs.nixlore.dev>
References: <85189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85189#issuecomment-613700132
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does that change here? I would expect this to still only include it for clang++. Come to think of it, wouldn't `CC=$CXX` be a nicer fix for those cases or does that not work?

Yeah, you're right - I was forgetting what the issue was there. We still need CXX to be used.
