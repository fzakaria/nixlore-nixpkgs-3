From: "martintrojer" <martintrojer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayward: init at 26.12.2
Date: Thu, 31 Dec 2026 15:37:00 +0000
Message-ID: <608924.c8258395722@nixpkgs.nixlore.dev>
In-Reply-To: <608924@nixpkgs.nixlore.dev>
References: <608924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608924#issuecomment-8258395722
X-GitHub-Login: martintrojer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 26.12.2 and addressed review comments (switched `systemdLibs`/`eudev` to `if/else`; commented why `dbus` stays gated on `withDbus || withScreencastSupport || withSystemd`).
