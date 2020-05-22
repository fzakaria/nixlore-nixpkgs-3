From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xpra: fails to attach on KDE Plasma
Date: Fri, 22 May 2020 08:20:08 +0000
Message-ID: <88035.c632564733@nixpkgs.nixlore.dev>
In-Reply-To: <88035@nixpkgs.nixlore.dev>
References: <88035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88035#issuecomment-632564733
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I updated the PR to include a patch (just dumped the file in for now). I also made this issue about pyxdg (managed to isolate which envvars cause the issue) https://github.com/NixOS/nixpkgs/issues/88593.
