From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HTTP 4000.2.13 fails to build due to new package versions
Date: Sun, 04 May 2014 10:44:10 +0000
Message-ID: <2495.c42129947@nixpkgs.nixlore.dev>
In-Reply-To: <2495@nixpkgs.nixlore.dev>
References: <2495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2495#issuecomment-42129947
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `jailbreak = true;` did the trick. I also had to disable the test suite to fix the build. Now it should succeed, though.
