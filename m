From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cool-retro-term fails to run
Date: Wed, 30 Dec 2015 17:22:12 +0000
Message-ID: <12027.c168038064@nixpkgs.nixlore.dev>
In-Reply-To: <12027@nixpkgs.nixlore.dev>
References: <12027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12027#issuecomment-168038064
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's because there are more serious problems with how `qmltermwidget` is packaged.

@svenkeidel You are the maintainer of `qmltermwidget`, can you help us out here? I've taken a look at the package and I can't get it to respect Qt's QML import paths during installation.
