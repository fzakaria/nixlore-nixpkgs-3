From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LLVM, clang, and lldb 3.6
Date: Thu, 05 Mar 2015 06:45:18 +0000
Message-ID: <6668.c77315272@nixpkgs.nixlore.dev>
In-Reply-To: <6668@nixpkgs.nixlore.dev>
References: <6668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6668#issuecomment-77315272
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This clang actually seems to have issues finding the standard library on my stable-channel nixos. I strongly suspect this is due to changes in nixpkgs since stable, however. Looks like travis is broken on master, so can someone test it?
