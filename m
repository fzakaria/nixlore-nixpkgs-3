From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP fails to build on Debian
Date: Thu, 17 Nov 2016 13:21:08 +0000
Message-ID: <20491.c261244639@nixpkgs.nixlore.dev>
In-Reply-To: <20491@nixpkgs.nixlore.dev>
References: <20491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20491#issuecomment-261244639
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn, this is because I have LDAP on the host system.

```
# ls -lh /usr/include/ldap.h
-rw-r--r-- 1 root root 64K янв 26  2016 /usr/include/ldap.h
```
