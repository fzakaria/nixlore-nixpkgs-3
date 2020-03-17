From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Application Migration to fetchCargoTarball Implementation
Date: Tue, 17 Mar 2020 20:42:06 +0000
Message-ID: <79975.c600286936@nixpkgs.nixlore.dev>
In-Reply-To: <79975@nixpkgs.nixlore.dev>
References: <79975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79975#issuecomment-600286936
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are just three uses of the legacy fetcher left:

- https://github.com/NixOS/nixpkgs/pull/80243
- https://github.com/NixOS/nixpkgs/pull/81994
- https://github.com/NixOS/nixpkgs/pull/82213

If someone could help with reviewing/merging, that'd be great.  Once those three are gone, we can proceed with the deletion of the legacy infra and complete this ticket!
