From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucl: patch shebang configure so full-featured 'bash' is used, fix
Date: Sun, 04 Feb 2018 20:42:31 +0000
Message-ID: <34592.c362937909@nixpkgs.nixlore.dev>
In-Reply-To: <34592@nixpkgs.nixlore.dev>
References: <34592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34592#issuecomment-362937909
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this change to use some busybox shell variant as #!/bin/sh in the Nix sandbox should just be reverted.
