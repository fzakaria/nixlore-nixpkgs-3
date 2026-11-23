From: "gautema" <gautema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgbackrest: 2.58.0 -> 2.60.2
Date: Mon, 23 Nov 2026 10:21:07 +0000
Message-ID: <589381.c7097816149@nixpkgs.nixlore.dev>
In-Reply-To: <589381@nixpkgs.nixlore.dev>
References: <589381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589381#issuecomment-7097816149
X-GitHub-Login: gautema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123102107.K24-Zb0pZPq_N1ZxViksofouVBvIw2tR4LhNDqFpKbQ@z>

Tested on x86_64-linux (NixOS 26.05): builds cleanly, and an end-to-end round trip with an encrypted repo (`aes-256-cbc`) works — stanza-create, check, archive-push, full + diff backup, restore with WAL replay to the latest row.
