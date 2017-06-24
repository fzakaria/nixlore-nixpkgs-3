From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.09.02 -> 6.10.00
Date: Sat, 24 Jun 2017 19:48:08 +0000
Message-ID: <26795.c310861874@nixpkgs.nixlore.dev>
In-Reply-To: <26795@nixpkgs.nixlore.dev>
References: <26795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26795#issuecomment-310861874
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've disabled implicit multithreading which required Threading Building Blocks library. This is now tested on sandbox in NixOS and on OSX.
