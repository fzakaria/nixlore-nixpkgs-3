From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mutable users vs authorizedKeysFiles
Date: Sun, 24 Jun 2018 14:46:06 +0000
Message-ID: <42526.r131426149@nixpkgs.nixlore.dev>
In-Reply-To: <42526@nixpkgs.nixlore.dev>
References: <42526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42526#pullrequestreview-131426149
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes behaviour and might break existing setups, this definitively needs a changelog entry. And maybe we should keep the current behaviour for `stateVersion < 18.09` to avoid potentially loosing access after upgrading.
