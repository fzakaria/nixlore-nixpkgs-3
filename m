From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] nixos-version: Add lsb_release compatibility
Date: Wed, 03 Jul 2019 14:48:29 +0000
Message-ID: <23175.c508125806@nixpkgs.nixlore.dev>
In-Reply-To: <23175@nixpkgs.nixlore.dev>
References: <23175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23175#issuecomment-508125806
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos it would be good to have this installed by default, so programs can detect the OS, for example for telemetry collection.

I know 2 where it is needed:

- Mumble https://github.com/NixOS/nixpkgs/issues/51321 (upstream want to fix it)
- Steam https://github.com/NixOS/nixpkgs/issues/63839 (upstream probably don't care about us. that might change if we appear in their stats!)

We should at least have it as a package.
