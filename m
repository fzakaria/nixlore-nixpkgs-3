From: "rhokue" <rhokue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Workaround to make `which` a run-time dependency
Date: Sun, 07 Apr 2019 00:33:25 +0000
Message-ID: <58989.c480548530@nixpkgs.nixlore.dev>
In-Reply-To: <58989@nixpkgs.nixlore.dev>
References: <58989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58989#issuecomment-480548530
X-GitHub-Login: rhokue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, @veprbl, your description matches my experience and the investigations which @cleverca22 and I made while chatting on IRC, during which we used `strings` command to see if the path to the `which` binary is readable in any file. But it wasn't. Which is strange but it is how it is, I guess?

So, it would be nice if @peti could approve this PR as well. :)
