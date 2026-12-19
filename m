From: "aviraL27" <aviraL27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libredb-studio: init at 2.4.0
Date: Sat, 19 Dec 2026 15:28:27 +0000
Message-ID: <603774.c7869666231@nixpkgs.nixlore.dev>
In-Reply-To: <603774@nixpkgs.nixlore.dev>
References: <603774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603774#issuecomment-7869666231
X-GitHub-Login: aviraL27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @cevheri, I've pushed the 2.4.0 update in `bddabbbbf`. Only `sources.json` has changed (version and x64/arm64 hashes), with the launcher hash remaining unchanged.

Sandbox builds and smoke checks passed on both x86_64-linux (including PostgreSQL) and aarch64-linux (via QEMU).

Would appreciate it if you could take another look and re-approve when you get a chance. Thanks!
