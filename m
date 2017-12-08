From: "r-raymond" <r-raymond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logcheck service can't be built
Date: Fri, 08 Dec 2017 08:18:32 +0000
Message-ID: <31738.c350201727@nixpkgs.nixlore.dev>
In-Reply-To: <31738@nixpkgs.nixlore.dev>
References: <31738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31738#issuecomment-350201727
X-GitHub-Login: r-raymond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Absolutely. Don't know how I missed that. Whoever wants to investigate this, the obvious fix of adding `-r` to https://github.com/NixOS/nixpkgs/blob/6dbe55ca689cacebc31fa8d38b8660a819e14d81/nixos/modules/services/logging/logcheck.nix#L11 "fixes" the problem. I didn't investigate if I want that folder though.
