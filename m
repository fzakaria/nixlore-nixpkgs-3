From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC] libssl abstraction, default to libressl instead of openssl
Date: Mon, 23 Nov 2015 14:18:13 +0000
Message-ID: <10468.c158943632@nixpkgs.nixlore.dev>
In-Reply-To: <10468@nixpkgs.nixlore.dev>
References: <10468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10468#issuecomment-158943632
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed. I don't see a reason for this change, `packageOverrides` is perfectly enough.

Also for the discussion and a friendly reminder, that libressl and all other alternatives have seen less vulnerabilities because they are much less used than openssl.
