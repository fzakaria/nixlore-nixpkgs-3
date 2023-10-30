From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prune unused/unneeded/old versions of llvm
Date: Mon, 30 Oct 2023 14:18:53 +0000
Message-ID: <44372.c1785319733@nixpkgs.nixlore.dev>
In-Reply-To: <44372@nixpkgs.nixlore.dev>
References: <44372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44372#issuecomment-1785319733
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping LLVM 5 & 6 for NixOS 23.11.
We can explore LLVM 7 drop for NixOS 24.05 or 24.11 depending on the situation.
In https://github.com/NixOS/nixpkgs/pull/264364
