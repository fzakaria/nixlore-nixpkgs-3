From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox crashes on first run
Date: Thu, 26 Jan 2017 19:19:08 +0000
Message-ID: <21148.c275484512@nixpkgs.nixlore.dev>
In-Reply-To: <21148@nixpkgs.nixlore.dev>
References: <21148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21148#issuecomment-275484512
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect it's a problem with mapping PROT_WRITE|PROT_EXEC, a pax thing?

Maybe? I'm pretty out of my depth here. Isn't PaX enabled by default on NixOS now? In which case, why doesn't it affect me?
