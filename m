From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zabbix: 4.4.8 -> 5.0.2
Date: Tue, 18 Aug 2020 19:51:46 +0000
Message-ID: <87712.c675679779@nixpkgs.nixlore.dev>
In-Reply-To: <87712@nixpkgs.nixlore.dev>
References: <87712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87712#issuecomment-675679779
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
https://github.com/NixOS/nixpkgs/pull/87712
1 package blacklisted:
tests.nixos-functions.nixos-test

7 packages built:
zabbix.agent zabbix.proxy-mysql zabbix.proxy-pgsql zabbix.proxy-sqlite zabbix.server zabbix.server-mysql zabbix.web
```

might be nice to get some nixosTests, be easier to assert they are working as intended
