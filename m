From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim (and maybe vim): `v:progpath` is set to the unwrapped executable
Date: Tue, 11 Feb 2020 08:55:11 +0000
Message-ID: <78033.c584531916@nixpkgs.nixlore.dev>
In-Reply-To: <78033@nixpkgs.nixlore.dev>
References: <78033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78033#issuecomment-584531916
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a general problem with wrappers :-/ For example, tmux continuum (to save/restore tmux session) fails to restore various things on NixOS.
