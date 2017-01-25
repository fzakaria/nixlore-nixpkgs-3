From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgis: 2.2.1 -> 2.3.1
Date: Wed, 25 Jan 2017 12:40:14 +0000
Message-ID: <22126.c275098262@nixpkgs.nixlore.dev>
In-Reply-To: <22126@nixpkgs.nixlore.dev>
References: <22126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22126#issuecomment-275098262
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: 
Upgrading PostGIS is good to me, **but** upgrading silently PostgreSQL is not c39a50c54670cbd802402dec19cdd9ff7691194e.

* According to #7454  postgresql upgrade process is not automatic and require manual backup
* From postgis requirements http://postgis.net/docs/postgis_installation.html#install_requirements
    * a _PostgreSQL 9.2 or higher_ is ok.
    * _PostGIS 2.3.1. Best served with pgRouting 2.3.1 and PostgreSQL 9.6.1_
* Pg upgrade section is empty : http://nixos.org/nixos/manual/index.html#idm140737315607280

What about creating a specific PR to change system-default postgres version ?
