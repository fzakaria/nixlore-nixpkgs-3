From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes the git installation on Darwin
Date: Tue, 26 Nov 2013 08:46:56 +0000
Message-ID: <1277.c29275635@nixpkgs.nixlore.dev>
In-Reply-To: <1277@nixpkgs.nixlore.dev>
References: <1277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1277#issuecomment-29275635
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`all` includes a lot more platforms than just Darwin. Are you sure all of those -- like Cygwin -- actually build?

Also, I don't see how that setting might have any effect on your ability to install git on Darwin. Hydra builds xmlto anyway when it builds git, so adding Darwin to the list of platforms doesn't change anything. What exactly is the problem that you're trying to solve?
