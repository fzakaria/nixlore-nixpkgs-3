From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: 1.31.0 -> 1.32.0
Date: Sun, 20 Jan 2019 14:38:13 +0000
Message-ID: <54323.c455871725@nixpkgs.nixlore.dev>
In-Reply-To: <54323@nixpkgs.nixlore.dev>
References: <54323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54323#issuecomment-455871725
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems avoiding the bundled llvm is necessary at least on darwin:
https://github.com/NixOS/nixpkgs/pull/49708 descbribes breakage which is fixed by using the system llvm https://github.com/NixOS/nixpkgs/pull/49557
