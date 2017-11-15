From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: mysql ensureUsers should allow hostname
Date: Wed, 15 Nov 2017 06:21:49 +0000
Message-ID: <31592.c344497348@nixpkgs.nixlore.dev>
In-Reply-To: <31592@nixpkgs.nixlore.dev>
References: <31592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31592#issuecomment-344497348
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently this option creates mysql accounts that are authenticated via the system user database. Hostname is irrelevant for this authentication scheme.

What kind of authentication would you like to see there? Do you intend to specify a password for each user account or?
