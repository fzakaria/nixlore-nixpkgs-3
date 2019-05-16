From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nmap broken on new Darwin stdenv
Date: Thu, 16 May 2019 15:06:01 +0000
Message-ID: <61595.c493106692@nixpkgs.nixlore.dev>
In-Reply-To: <61595@nixpkgs.nixlore.dev>
References: <61595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61595#issuecomment-493106692
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can use llvm 6 here to fix this. It is weird homebrew doesn’t hit this though. I wonder if the SDKs are still on libcxx 6?
