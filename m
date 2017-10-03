From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 0.23.0 -> 0.23.1
Date: Tue, 03 Oct 2017 18:50:25 +0000
Message-ID: <29966.c333942095@nixpkgs.nixlore.dev>
In-Reply-To: <29966@nixpkgs.nixlore.dev>
References: <29966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29966#issuecomment-333942095
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/crystal-lang/crystal/pull/4687
I just found that crystal will try to find its version from `.git` directory, if there is no `.git` directory, it inherits the version of compiler used to compile itself.
So I guess we need to manually patch the compiler version info.
