From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: support fuse mounts
Date: Thu, 23 May 2019 08:55:08 +0000
Message-ID: <14624.c495128857@nixpkgs.nixlore.dev>
In-Reply-To: <14624@nixpkgs.nixlore.dev>
References: <14624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14624#issuecomment-495128857
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround is to just add them manually: https://nixos.org/nixos/manual/options.html#opt-fileSystems
I had problems mounting a fuse drive one time but I managed to solve it here: https://github.com/NixOS/nixpkgs/issues/46529

This issue is just about `nixos-generate-config` to detect them automatically and add them to your config before you install NixOS.
