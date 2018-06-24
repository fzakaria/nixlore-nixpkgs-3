From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrentRasterbar: fix build, restructure
Date: Sun, 24 Jun 2018 00:20:39 +0000
Message-ID: <42409.c399719337@nixpkgs.nixlore.dev>
In-Reply-To: <42409@nixpkgs.nixlore.dev>
References: <42409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42409#issuecomment-399719337
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This usually happens when you run out of file descriptors or the borg reached it's limit I think.
Should be unrelated if it actually builds or not.

@andir Could you run the darwin build again?
