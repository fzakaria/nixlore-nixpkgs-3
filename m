From: "rahulmutt" <rahulmutt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure on using haskell.compiler.ghcHEAD environment
Date: Thu, 31 Mar 2016 06:29:37 +0000
Message-ID: <14333.c203777938@nixpkgs.nixlore.dev>
In-Reply-To: <14333@nixpkgs.nixlore.dev>
References: <14333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14333#issuecomment-203777938
X-GitHub-Login: rahulmutt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I manually ran that last command in the shell adding -optl-lpthread and it built fine. Seems like a problem with the GHC build system, but that still doesn't explain why the global lib directory was used.
