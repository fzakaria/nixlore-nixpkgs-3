From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add further targets to rustc?
Date: Wed, 22 May 2024 13:33:47 +0000
Message-ID: <70238.c2124813584@nixpkgs.nixlore.dev>
In-Reply-To: <70238@nixpkgs.nixlore.dev>
References: <70238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70238#issuecomment-2124813584
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that cross-compiling rust from an aarch64-darwin host to any other target is currently broken by: https://github.com/NixOS/nixpkgs/issues/180771
