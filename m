From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deluge 2.0.3 and libtorrentRasterbar 1.2.5
Date: Wed, 15 Jan 2020 13:58:14 +0000
Message-ID: <77762.c574670898@nixpkgs.nixlore.dev>
In-Reply-To: <77762@nixpkgs.nixlore.dev>
References: <77762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77762#issuecomment-574670898
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! Sorry for not following-up on my PR :cat2: .

On that thread there was discussion from some folks experiencing missing icons (quite possibly fixed with a rebase or changes you've made), so hopefully that's not a problem still.... but the other detail was ensuring the NixOS service module is fixed/updated accordingly.  I don't know anything about that.

As a start, let's see what running the test does:

@GrahamcOfBorg test deluge
