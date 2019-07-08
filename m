From: "Axel-Naumann" <Axel-Naumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Mon, 08 Jul 2019 15:47:58 +0000
Message-ID: <64319.c509281476@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-509281476
X-GitHub-Login: Axel-Naumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cling needs a patched clang but can work on an original llvm. It's very sensitive to versions though - cling requires llvm 5.0. An upgrade to a newer llvm will happen still this year, but that, too, will then require a specific llvm version. We don't have the resources to maintain compatibility across llvm versions.
