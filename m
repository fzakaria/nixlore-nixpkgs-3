From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llvmPackages: 5 -> 7 on Linux, keep Darwin at 5 until fixed
Date: Sat, 15 Dec 2018 05:47:15 +0000
Message-ID: <49402.c447539809@nixpkgs.nixlore.dev>
In-Reply-To: <49402@nixpkgs.nixlore.dev>
References: <49402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49402#issuecomment-447539809
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any issues on darwin? This would help us out because llvm 7 contains dsymutil which is needed to fix #52148.
