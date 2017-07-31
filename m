From: "nunziotocci" <nunziotocci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postage: init at 3.2.17 & add NixOS module
Date: Mon, 31 Jul 2017 19:48:21 +0000
Message-ID: <27796.c319176162@nixpkgs.nixlore.dev>
In-Reply-To: <27796@nixpkgs.nixlore.dev>
References: <27796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27796#issuecomment-319176162
X-GitHub-Login: nunziotocci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't do privsep, but you can run it as an unprivileged user.

Normally, we expect the webserver version of Postage to be behind nginx/apache, with a firewall blocking public access.
