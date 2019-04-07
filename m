From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse3: use /etc/fuse.conf for configuration
Date: Sun, 07 Apr 2019 20:57:45 +0000
Message-ID: <59043.c480629055@nixpkgs.nixlore.dev>
In-Reply-To: <59043@nixpkgs.nixlore.dev>
References: <59043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59043#issuecomment-480629055
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Yarny0 thank you very much for the great review :)

Regarding the possible improvement: Yes, that's a good idea but I also have some doubts that the behaviour could change in the future. Since I don't mind updating the patch if the file changes I'll merge it as it is but we/I could consider making an upstream PR to make it easier to configure (e.g. by introducing a Meson option). And thanks for the pinging me :)

**Edit:** @matthewbauer I've changed the commit message slightly - hope that's ok.
