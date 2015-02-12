From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] add package.el-based emacs package builder
Date: Thu, 12 Feb 2015 14:34:16 +0000
Message-ID: <6250.c74079870@nixpkgs.nixlore.dev>
In-Reply-To: <6250@nixpkgs.nixlore.dev>
References: <6250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6250#issuecomment-74079870
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! However, I think melpa derivation should go into `build-support` and packages into `top-level/emacs-melpa-packages.nix` or something.

Also, I wonder what is the rational reason behind this `self:` thingy?
