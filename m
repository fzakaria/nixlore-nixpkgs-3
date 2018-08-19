From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linbox: Add darwin support
Date: Sun, 19 Aug 2018 14:57:04 +0000
Message-ID: <45015.c414133279@nixpkgs.nixlore.dev>
In-Reply-To: <45015@nixpkgs.nixlore.dev>
References: <45015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45015#issuecomment-414133279
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does suffer from the same issue, building without this commit but with the fflas-ffpack commit fails tests. 

I don't know how many more sage dependencies need fixing, I just keep rebuilding and fixing what fails.
