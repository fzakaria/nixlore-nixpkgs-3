From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] C++ compilers: Be sane with standard libraries
Date: Tue, 14 Apr 2020 20:30:44 +0000
Message-ID: <85189.c613665623@nixpkgs.nixlore.dev>
In-Reply-To: <85189@nixpkgs.nixlore.dev>
References: <85189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85189#issuecomment-613665623
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does that change here? I would expect this to still only include it for clang++. Come to think of it, wouldn't `CC=$CXX` be a nicer fix for those cases or does that not work?
