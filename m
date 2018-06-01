From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install GOG games
Date: Fri, 01 Jun 2018 19:13:26 +0000
Message-ID: <41364.c393982184@nixpkgs.nixlore.dev>
In-Reply-To: <41364@nixpkgs.nixlore.dev>
References: <41364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41364#issuecomment-393982184
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coretemp This might interest you: https://github.com/systemd/mkosi

I attempted to package it but it needs quite a bit of patching to work on NixOS, and many of its dependencies (dnf, yum, arch-install-scripts) aren't packaged yet.
