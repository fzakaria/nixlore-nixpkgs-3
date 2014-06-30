From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc_multi: fix ldd on x86_64
Date: Mon, 30 Jun 2014 05:20:19 +0000
Message-ID: <2354.c47495622@nixpkgs.nixlore.dev>
In-Reply-To: <2354@nixpkgs.nixlore.dev>
References: <2354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2354#issuecomment-47495622
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, actually, wine — a stereotypical callPackage_i686 example — doesn't depend on glibc_multi. Grepping says that VirtualBox and Android SDK (and unmerged Steam changes, I guess) are the only users.
