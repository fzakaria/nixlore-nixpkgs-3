From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/keymap: disable xterm DM
Date: Sun, 14 Jan 2018 19:33:42 +0000
Message-ID: <33755.c357535646@nixpkgs.nixlore.dev>
In-Reply-To: <33755@nixpkgs.nixlore.dev>
References: <33755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33755#issuecomment-357535646
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I noticed. :/ I'm not quite sure what's causing it, but I am considering reviving #33719 with a delay before the initial focus attempt in order to remedy it. It would be grand if someone has a better idea at debugging this, however, since I'm just piling workaround upon workaround...
