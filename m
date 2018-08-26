From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firejail: add wrappedPackages option
Date: Sun, 26 Aug 2018 17:09:50 +0000
Message-ID: <45469.c416053583@nixpkgs.nixlore.dev>
In-Reply-To: <45469@nixpkgs.nixlore.dev>
References: <45469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45469#issuecomment-416053583
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a reminder for myself: I should try to do this using `symlinkJoin`. See e.g. https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/video/mpv/wrapper.nix
