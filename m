From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] override newaliases and mailq with symlinks
Date: Wed, 30 Dec 2015 20:10:54 +0000
Message-ID: <12033.c168066513@nixpkgs.nixlore.dev>
In-Reply-To: <12033@nixpkgs.nixlore.dev>
References: <12033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12033#issuecomment-168066513
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know ... this "fix" seems like a really bad idea. The build process is broken in some way, and this patch manually overwrites some of the broken artifacts (that we are aware of). I'd rather not merge this patch but fix the Postfix build process instead.
