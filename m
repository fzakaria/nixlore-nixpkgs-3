From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove .dir-locals.el
Date: Wed, 10 Oct 2018 13:16:05 +0000
Message-ID: <48157.c428566998@nixpkgs.nixlore.dev>
In-Reply-To: <48157@nixpkgs.nixlore.dev>
References: <48157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48157#issuecomment-428566998
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well for one, I shouldn't have to change my emacs config and enable emacs features I don't care about to be able to productively contribute to nixpkgs. That's a silly thing to annoy any drive-by or first-time contributor with.

Also, my emacs config file is not writable, so I can't just get emacs to do it for me. I just home-manager to install the file from my dotfiles repo so it's a symlink to the nix store.
