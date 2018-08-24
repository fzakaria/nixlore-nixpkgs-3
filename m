From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_4_18 mouse pointer does not move when using USB mouse
Date: Fri, 24 Aug 2018 15:22:52 +0000
Message-ID: <45165.c415792749@nixpkgs.nixlore.dev>
In-Reply-To: <45165@nixpkgs.nixlore.dev>
References: <45165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45165#issuecomment-415792749
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone else did the bisecting [here](https://bugzilla.kernel.org/show_bug.cgi?id=200849#c5) and the root cause is https://github.com/torvalds/linux/commit/f07b3c1da92db108662f99417a212fc1eddc44d1.
