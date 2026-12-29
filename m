From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix-tlspol: fix SecureBits
Date: Tue, 29 Dec 2026 16:52:09 +0000
Message-ID: <608979.c8192923821@nixpkgs.nixlore.dev>
In-Reply-To: <608979@nixpkgs.nixlore.dev>
References: <608979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608979#issuecomment-8192923821
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a bug in systemd. Would be good to fix it upstream.

> This option may appear more than once, in which case the secure bits are ORed.

https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#SecureBits=
