From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: nixos: mkEnableOption on steroids for discoverable `man configuration.nix`
Date: Thu, 21 Apr 2016 09:17:25 +0000
Message-ID: <14860.c212825189@nixpkgs.nixlore.dev>
In-Reply-To: <14860@nixpkgs.nixlore.dev>
References: <14860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14860#issuecomment-212825189
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR doesn't really describe what it does. What does the generated manpage look like?

:-1: on function names like `mkWheneverToPkgOption`, I have no idea what that does. In general, I don't like adding more abstraction/obfuscation to the NixOS module system - when I see `mkOption` I know what it does; functions like `mkEnableOption'` just make it harder to understand a module.
