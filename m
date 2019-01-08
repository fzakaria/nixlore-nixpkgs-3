From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Tue, 08 Jan 2019 01:06:31 +0000
Message-ID: <53599.c452138250@nixpkgs.nixlore.dev>
In-Reply-To: <53599@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#issuecomment-452138250
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your thorough feedback and sorry for what appears to have been a pretty sloppy PR.

> @jbaum98 Why `enableParallelBuilding = true;` in all the packages you've added?

This could be entirely misguided, but I always set `enableParallelBuilding = true;` because I think 99% you want to be using all your cores, in part based on #5489.
