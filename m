From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] biboumi: init at 6.1
Date: Sun, 08 Oct 2017 14:32:30 +0000
Message-ID: <30193.c335010560@nixpkgs.nixlore.dev>
In-Reply-To: <30193@nixpkgs.nixlore.dev>
References: <30193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30193#issuecomment-335010560
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For nixos it might be also interesting how many files, the daemon would store in this directory.
We chmod on startup the database directory and allocate static uid/gids for the username, if a services stores many files (to avoid recursive chmod).
