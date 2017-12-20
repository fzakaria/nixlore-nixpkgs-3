From: "nickbeljaev" <nickbeljaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: solvespace release-17.09
Date: Wed, 20 Dec 2017 00:02:56 +0000
Message-ID: <32819.c352924028@nixpkgs.nixlore.dev>
In-Reply-To: <32819@nixpkgs.nixlore.dev>
References: <32819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32819#issuecomment-352924028
X-GitHub-Login: nickbeljaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Jan, please, do one more test - click open in Your solvespace. I got a clean 17.09 and it has a  solvespace 3.0 workload with a visible menu and white fields of sizes, but it suffers from an old error - it crashes on the clik File -> Open, check it out please.

PS Do You have an explanation why the prog installed in the clean 17.09 differs from the program installed exactly in 17.09 in which it was previously build from a local tree?
I come up with one explanation - some libraries are not reinstalled at the same time.
