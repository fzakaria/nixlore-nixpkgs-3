From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils: exposes its own libraries on the linker's default search path
Date: Thu, 27 Dec 2018 21:09:36 +0000
Message-ID: <52553.c450231720@nixpkgs.nixlore.dev>
In-Reply-To: <52553@nixpkgs.nixlore.dev>
References: <52553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52553#issuecomment-450231720
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds okay though. binutils should include the system directories by default anyway. I think the original idea was that this would provide a jumping off point for platforms where we don't have bootstrap tools for. Recently, I think we have very few users relying on these stdenvs.
