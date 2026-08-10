From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: allow custom nixpkgs path.
Date: Mon, 10 Aug 2026 13:07:32 +0000
Message-ID: <73458.c5240703046@nixpkgs.nixlore.dev>
In-Reply-To: <73458@nixpkgs.nixlore.dev>
References: <73458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73458#issuecomment-5240703046
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be obsolete now. "nixos-container" supports "--nixos-path" for both create and update (the latter added in #79736), as well as flakes via "--flake". Custom nixpkgs can also be selected through "NIX_PATH".
