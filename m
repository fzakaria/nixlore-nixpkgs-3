From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/zfs: Don't force import by default
Date: Tue, 13 Mar 2018 08:22:47 +0000
Message-ID: <36882.c372583418@nixpkgs.nixlore.dev>
In-Reply-To: <36882@nixpkgs.nixlore.dev>
References: <36882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36882#issuecomment-372583418
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that a shut down doesn't properly export the pool. At least when I have NixOS installed, then do a proper shutdown and then I boot the live iso and try to import the pool, I'll get the message that I need to force-import it.
