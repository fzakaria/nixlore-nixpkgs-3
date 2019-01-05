From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.ldap3: 2.5.1 -> 2.5.2
Date: Sat, 05 Jan 2019 16:32:46 +0000
Message-ID: <53236.c451669398@nixpkgs.nixlore.dev>
In-Reply-To: <53236@nixpkgs.nixlore.dev>
References: <53236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53236#issuecomment-451669398
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh do you know what's going on (on PyPI, probably)?

PyPI links to source tarball with empty `ldap3/protocol/sasl/digestMd5.py`, even though the linked egg contains a non-empty file at this location. Upstream GitHub repository also contains a nonempty file.

Should I switch `src` to the GitHub release tarball?
