From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: skanlite does not start
Date: Mon, 13 Jan 2020 03:49:47 +0000
Message-ID: <77550.c573498727@nixpkgs.nixlore.dev>
In-Reply-To: <77550@nixpkgs.nixlore.dev>
References: <77550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77550#issuecomment-573498727
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is #65399, it can be fixed by adding `wrapQtAppsHook`
