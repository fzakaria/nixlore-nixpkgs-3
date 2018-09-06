From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx module: missing resolve option
Date: Thu, 06 Sep 2018 13:17:50 +0000
Message-ID: <46147.c419089441@nixpkgs.nixlore.dev>
In-Reply-To: <46147@nixpkgs.nixlore.dev>
References: <46147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46147#issuecomment-419089441
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.nginx.proxyResolveWhileRunning = true;` works around this for you.

Also since we don't support the commercial version, I'm closing this. If you need support for it please open a PR :)
