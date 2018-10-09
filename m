From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/emby : use the dataDir option
Date: Tue, 09 Oct 2018 08:56:29 +0000
Message-ID: <48043.c428114715@nixpkgs.nixlore.dev>
In-Reply-To: <48043@nixpkgs.nixlore.dev>
References: <48043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48043#issuecomment-428114715
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Thank you.

From what I can tell, datadir was previously just ignored, so this should probably be backported to the release. If you agree, please open a PR against the release branch as well.
