From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo must be owned by uid 0 and have the setuid bit set
Date: Fri, 17 Feb 2017 20:45:42 +0000
Message-ID: <22914.c280761725@nixpkgs.nixlore.dev>
In-Reply-To: <22914@nixpkgs.nixlore.dev>
References: <22914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22914#issuecomment-280761725
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-user-chroot breaks sudo for instance with the same error message. There might a fix for that, but I have not yet looked into it.
