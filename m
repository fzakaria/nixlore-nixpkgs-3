From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replace use of `which` with `command -v` in i3 scripts
Date: Sun, 22 Feb 2015 13:46:55 +0000
Message-ID: <6363.c75436111@nixpkgs.nixlore.dev>
In-Reply-To: <6363@nixpkgs.nixlore.dev>
References: <6363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6363#issuecomment-75436111
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be really good to test whether these changes actually work, i.e. the commit message should describe the problem that currently exists. As it is, applying this patches comes with the clear risk of unintended consequences of applying it, but there's no clear advantage to be gained.
