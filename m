From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librecad: add .desktop file and icon
Date: Mon, 22 Apr 2019 08:47:58 +0000
Message-ID: <60008.c485366438@nixpkgs.nixlore.dev>
In-Reply-To: <60008@nixpkgs.nixlore.dev>
References: <60008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60008#issuecomment-485366438
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just an optional suggestion, you could use `install -D src dest` to copy the file and create the directory at the same time.

Thanks, I'll probably do that going forward (I've been adding XDG files to a bunch of packages which are missing them). If you'd rather see this switched over to use `install` then I'm happy to do so.
