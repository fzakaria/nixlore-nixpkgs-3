From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openldap: Support configuring the log level
Date: Fri, 14 Dec 2018 10:12:39 +0000
Message-ID: <51624.c447279202@nixpkgs.nixlore.dev>
In-Reply-To: <51624@nixpkgs.nixlore.dev>
References: <51624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51624#issuecomment-447279202
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, looking good!

Ran `nixosTests.openldap`, works :-)

By any chance, could you take a look at `nss-pam-ldapd`, which is currently broken on master?
I guess you need that too :-)

We have a more complete `nixosTests.ldap`, which can then be run, too.
