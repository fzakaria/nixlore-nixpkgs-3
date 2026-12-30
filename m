From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: virtualisation: Add option to allow EFI firmware to be mutable
Date: Wed, 30 Dec 2026 11:20:28 +0000
Message-ID: <589753.r6559272507@nixpkgs.nixlore.dev>
In-Reply-To: <589753@nixpkgs.nixlore.dev>
References: <589753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589753#pullrequestreview-6559272507
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230112028.fYZTC0l75-IR1uEvJ083EphcRu3hv9x_XEsOdgOW0W8@z>

Changes requested.

Nice. I'm keen to see UEFI capsule updates!

PR LGTM, pending:

* comments left
* typo in commit/PR: mutabable -> mutable
* a test in https://github.com/NixOS/nixpkgs/tree/master/nixos/tests would be nice, so this doesn't regress!
