From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running latest TextAdept gives "seg fault".
Date: Wed, 29 May 2019 17:27:45 +0000
Message-ID: <60299.c497032884@nixpkgs.nixlore.dev>
In-Reply-To: <60299@nixpkgs.nixlore.dev>
References: <60299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60299#issuecomment-497032884
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. There are multiple possible causes and they are all a bit complicated (and so workarounds are not applied by default or do not even exist in an automatic form).

It might be OpenGL driver issue (general case of that is being discussed on its own… approximately all the time… and it's complicated because of dependence on hardware).

It might be locale-related (which also has its own discussion from time to time… there is a nice solution that adds triple-digit number of megabytes to closure size which is not nice for containers, so it's all complicated)

It might be something else entirely, of course.
