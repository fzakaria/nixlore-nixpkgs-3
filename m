From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat: rewrite module
Date: Mon, 06 Apr 2020 04:27:14 +0000
Message-ID: <84377.c609558276@nixpkgs.nixlore.dev>
In-Reply-To: <84377@nixpkgs.nixlore.dev>
References: <84377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84377#issuecomment-609558276
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are you using the tomcat module in production?

Yes.

> are you using tomcat directly as a web server, or are you using it with a reverse proxy, etc...?

With a reverse proxy which lives on another machine connected via VPN. I'm also making local requests directly to Tomcat.

> are you storing any secrets in the nix store with this module?

I don't think so. (SSL is handled by the reverse proxy.)

> what connectors and ports are you using?

HTTP on 8080.
