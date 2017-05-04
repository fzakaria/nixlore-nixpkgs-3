From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add some documentation on finding/getting an editor after installation
Date: Thu, 04 May 2017 15:04:52 +0000
Message-ID: <25376.c299212910@nixpkgs.nixlore.dev>
In-Reply-To: <25376@nixpkgs.nixlore.dev>
References: <25376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25376#issuecomment-299212910
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest we deprecate ``programs.vim.defaultEditor`` and ``services.emacs.defaultEditor`` and wrap the environment variable to something nice like ``programs.editor.default = nano|emacs|vim`` like it has been done with``services.xserver.windowManager.default``.
