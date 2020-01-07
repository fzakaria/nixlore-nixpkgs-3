From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plan9port:
Date: Tue, 07 Jan 2020 17:41:08 +0000
Message-ID: <77228.c571693348@nixpkgs.nixlore.dev>
In-Reply-To: <77228@nixpkgs.nixlore.dev>
References: <77228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77228#issuecomment-571693348
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably a silly question, I haven't used anything from plan9port for ages, but why not just wrap the binaries with this environment variable?

Actually, digging deeper I see that the `9` command does this wrapping. So this module is not necessary if one can remember to run `9 acme` or `9 rc`.
