From: "compilersEllie" <compilersEllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtkit: fix build
Date: Tue, 17 Apr 2018 23:23:41 +0000
Message-ID: <38847.c382188981@nixpkgs.nixlore.dev>
In-Reply-To: <38847@nixpkgs.nixlore.dev>
References: <38847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38847#issuecomment-382188981
X-GitHub-Login: compilersEllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I was, but then tried to switch to stable to get a fix.
I went back to unstable to try this fix (with the new updates).

Must be doing something wrong still. I'm getting locale issues similar to 
 https://github.com/NixOS/nixpkgs/issues/38991

I'm happy to move this to a new issue if anyone is free to help.

Output from the commands you suggested.
https://pastebin.com/GhtLpMv3

Edit: Fixed it a few days ago. Had to remove stable explicitly (though it didn't seem to be in --list).
Thanks for your help.
