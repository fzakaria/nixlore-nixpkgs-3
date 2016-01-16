From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-autosync: init at 0.2.3
Date: Sat, 16 Jan 2016 17:13:35 +0000
Message-ID: <12367.c172229272@nixpkgs.nixlore.dev>
In-Reply-To: <12367@nixpkgs.nixlore.dev>
References: <12367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12367#issuecomment-172229272
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @FRidh  for the merge. Regarding test dependencies, the main problem is the python ledger module which is a mess to build (https://groups.google.com/forum/#!msg/ledger-cli/bcfZ7Rf68bY/TtcjZgPlqekJ) and not really useful I guess.
