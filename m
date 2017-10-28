From: "jnugh" <jnugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch/test issue with GNOME
Date: Sat, 28 Oct 2017 11:51:29 +0000
Message-ID: <21439.c340185425@nixpkgs.nixlore.dev>
In-Reply-To: <21439@nixpkgs.nixlore.dev>
References: <21439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21439#issuecomment-340185425
X-GitHub-Login: jnugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @bjornfor `nixos-rebuild switch` restarts X11 even if I'm not logged in via gdm (tested using SSH).
Just to verify this I also created a new user: first run of `nixos-rebuild switch` from withing my gnome3 session restarted X.
