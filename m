From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh : promptinit and compinit definition files not found
Date: Sun, 04 Jan 2015 11:58:29 +0000
Message-ID: <5571.c68630413@nixpkgs.nixlore.dev>
In-Reply-To: <5571@nixpkgs.nixlore.dev>
References: <5571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5571#issuecomment-68630413
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:
/usr/local/share/zsh/site-functions:/nix/store/z2acn6qlpjr3jigkgdg4c75b58bmf9n7-zsh-5.0.7/share/zsh/site-functions:/nix/store/z2acn6qlpjr3jigkgdg4c75b58bmf9n7-zsh-5.0.7/share/zsh/5.0.7/functions

After:
/home/cray/.nix-profile/share/zsh/site-functions:/nix/var/nix/profiles/default/share/zsh/site-functions:/run/current-system/sw/share/zsh/site-functions
