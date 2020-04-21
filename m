From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add bool type to enable options, or make use of mkEnableOption
Date: Tue, 21 Apr 2020 07:16:50 +0000
Message-ID: <85628.c616999755@nixpkgs.nixlore.dev>
In-Reply-To: <85628@nixpkgs.nixlore.dev>
References: <85628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85628#issuecomment-616999755
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `rebuild-linux` tag is no longer applicable, I initially overlooked a case where the default value was true (so it could/should not be switched to `mkEnableOption`), after fixing this, the tag stayed though. Is there a way to recompute those tags from github ci?
