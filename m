From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onedrive: 2.3.10 -> 2.3.11
Date: Wed, 13 Nov 2019 21:21:47 +0000
Message-ID: <73360.c553608974@nixpkgs.nixlore.dev>
In-Reply-To: <73360@nixpkgs.nixlore.dev>
References: <73360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73360#issuecomment-553608974
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ryantm's auto updater will just scrap information from nix evaluations and try to bump the version and sha256 entries. Just need  write it in a way that isn't specific to the version (E.g. some paths may have version information which would be invalid when updating.)

Essentially ryantm updates are free if you don't make assumptions about being a particular version.
