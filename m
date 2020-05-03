From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Desktop entry won't open bluejeans
Date: Sun, 03 May 2020 20:11:23 +0000
Message-ID: <86498.c623173550@nixpkgs.nixlore.dev>
In-Reply-To: <86498@nixpkgs.nixlore.dev>
References: <86498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86498#issuecomment-623173550
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abangser This was a thing I wanted to suggest, you can use bluejeans-1.32, it is the version that comes in the stable nixos-20.03. The master ships the 2.x version, which appears to have the problems on your setup. You probably could stick with 1.32 for now, it should be as functional. Feel free to reopen, if that doesn't resolve the problem for you.
