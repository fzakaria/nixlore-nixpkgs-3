From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild does not apply UID/GID change when mutableUsers = false
Date: Thu, 07 Jan 2016 01:05:38 +0000
Message-ID: <12170.c169513891@nixpkgs.nixlore.dev>
In-Reply-To: <12170@nixpkgs.nixlore.dev>
References: <12170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12170#issuecomment-169513891
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens Removing the entries manually from /etc/passwd and /etc/group worked for me.
