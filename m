From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: Check syntax also at build time
Date: Mon, 05 Mar 2018 16:11:55 +0000
Message-ID: <35395.c370471020@nixpkgs.nixlore.dev>
In-Reply-To: <35395@nixpkgs.nixlore.dev>
References: <35395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35395#issuecomment-370471020
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And dns or hostnames in case of nginx. This could work in special cases, if the user  takes care of it, but not in general. In other words, I could imagine an optional function that takes the configuration as input and returns a new store paths while checking the syntax - users would have to enable this feature and it would be required to disable sandboxes for this to work.
