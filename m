From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spark: Fix tarball hash.
Date: Tue, 08 Mar 2016 13:49:57 +0000
Message-ID: <13752.c193792269@nixpkgs.nixlore.dev>
In-Reply-To: <13752@nixpkgs.nixlore.dev>
References: <13752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13752#issuecomment-193792269
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, spark uses fetchzip, that must be the reason for the discrepancy I'm seeing
