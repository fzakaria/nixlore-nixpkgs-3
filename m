From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: NFS
Date: Wed, 16 Mar 2016 22:10:09 +0000
Message-ID: <13278.c197576602@nixpkgs.nixlore.dev>
In-Reply-To: <13278@nixpkgs.nixlore.dev>
References: <13278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13278#issuecomment-197576602
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas  This wiki entry contains a manual command `mkdir /export`. While the content is useful otherwise, it doesn't solve the NFS problem declaratively. Do you know how such a simple command should be turned into a Nix module? To me, it appears that all that needs to happen is that all the mount points need to be created by the NFS module via something like `mkdir -p`.
