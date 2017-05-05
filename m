From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS taskserver module broken in nixos-unstable
Date: Fri, 05 May 2017 08:49:34 +0000
Message-ID: <25529.c299413859@nixpkgs.nixlore.dev>
In-Reply-To: <25529@nixpkgs.nixlore.dev>
References: <25529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25529#issuecomment-299413859
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks to me like the `boolToString` helper turned what was previously a Python bool literal into a variable lookup (`True` turned into `true`).
