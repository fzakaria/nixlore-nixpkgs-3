From: "janaakhterov" <janaakhterov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install polybar with i3 support using `--arg i3Support`
Date: Wed, 22 May 2019 22:04:58 +0000
Message-ID: <61724.c494991703@nixpkgs.nixlore.dev>
In-Reply-To: <61724@nixpkgs.nixlore.dev>
References: <61724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61724#issuecomment-494991703
X-GitHub-Login: janaakhterov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I guess that could be because of those settings. I just installed nix using the default script provided on the website. Maybe try to install polybar, then go to root and `find . -name "polybar"`. At least that's what I did to find that file.
