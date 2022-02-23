From: "kaldonir" <kaldonir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git drops nix store paths into git hook shebangs, breaking them on GC
Date: Wed, 23 Feb 2022 13:46:57 +0000
Message-ID: <54550.c1048798912@nixpkgs.nixlore.dev>
In-Reply-To: <54550@nixpkgs.nixlore.dev>
References: <54550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54550#issuecomment-1048798912
X-GitHub-Login: kaldonir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this issue after removing lots of `result` links and doing a garbage-collect. This issue still seems to be relevant.
