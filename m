From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Modular OpenLDAP
Date: Mon, 09 Jan 2017 08:02:40 +0000
Message-ID: <21764.c271227535@nixpkgs.nixlore.dev>
In-Reply-To: <21764@nixpkgs.nixlore.dev>
References: <21764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21764#issuecomment-271227535
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ldif
dn: cn=module{0},cn=config
cn: module{0}
objectClass: olcModuleList
olcModuleLoad: {0}back_mdb
```
