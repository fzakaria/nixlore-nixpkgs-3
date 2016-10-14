From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slock service: init [wip]
Date: Fri, 14 Oct 2016 18:23:57 +0000
Message-ID: <19536.c253882558@nixpkgs.nixlore.dev>
In-Reply-To: <19536@nixpkgs.nixlore.dev>
References: <19536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19536#issuecomment-253882558
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda Yeah, it only works when I run it as root. But there's a page on the wiki on how to use the setuid wrapper for it, I can make that part of the service configuration. I'll try making it a user service and see if I have more luck, thanks!

I'll make a new PR when that's ready.
