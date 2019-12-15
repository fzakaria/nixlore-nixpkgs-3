From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: mark `units` option as internal
Date: Sun, 15 Dec 2019 22:22:15 +0000
Message-ID: <74624.r332291709@nixpkgs.nixlore.dev>
In-Reply-To: <74624@nixpkgs.nixlore.dev>
References: <74624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74624#pullrequestreview-332291709
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks reasonable to me since unit options should be able to be overridden via `netdevs`, `links` and `networks`.

cc @arianvp

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
