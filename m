From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: support overriding experimental targets
Date: Fri, 01 Feb 2019 10:28:19 +0000
Message-ID: <54995.c459677463@nixpkgs.nixlore.dev>
In-Reply-To: <54995@nixpkgs.nixlore.dev>
References: <54995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54995#issuecomment-459677463
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that we already build llvm with all kinds of weird architectures https://llvm.org/doxygen/Triple_8h_source.html it would be hard to justify not just to include risc-v in the list.

cc @shlevy (as you did risc-v stuff in the past)
