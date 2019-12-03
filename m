From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.[open]ldap: port to python
Date: Tue, 03 Dec 2019 07:13:28 +0000
Message-ID: <74851.c561033502@nixpkgs.nixlore.dev>
In-Reply-To: <74851@nixpkgs.nixlore.dev>
References: <74851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74851#issuecomment-561033502
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you update the two commit messages to start with `nixosTests.ldap` / `nixosTests.openldap`?

the [contributing](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) guide says it would be `nixos/ldap: msg` and `nixos/openldap: msg`. Where does the new requirement come from?
```
(pkg-name | nixos/<module>): (from -> to | init at version | refactor | etc)

(Motivation for change. Additional information.)
```
