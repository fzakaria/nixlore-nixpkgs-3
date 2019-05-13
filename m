From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.asyncssh: 1.15.1 -> 1.16.1, fixing build with some caveats around ec25519 support
Date: Mon, 13 May 2019 08:00:19 +0000
Message-ID: <60553.c491717106@nixpkgs.nixlore.dev>
In-Reply-To: <60553@nixpkgs.nixlore.dev>
References: <60553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60553#issuecomment-491717106
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you've integrated the `pyopenssl` change #61325.
Sorry that you went out of your way to fix this and I already did similar.

Do you think upstream could use `0o321` for the sftp test?
