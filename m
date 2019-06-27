From: "JonnyHaystack" <JonnyHaystack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install polybar with i3 support using `--arg i3Support`
Date: Thu, 27 Jun 2019 11:48:41 +0000
Message-ID: <61724.c506313460@nixpkgs.nixlore.dev>
In-Reply-To: <61724@nixpkgs.nixlore.dev>
References: <61724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61724#issuecomment-506313460
X-GitHub-Login: JonnyHaystack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, I fixed my problem. It was caused by a bug in the version of proot that I was using. I upgraded to a more recent build from their CI server (it isn't in the proot static builds on GitHub), and now it works fine.
