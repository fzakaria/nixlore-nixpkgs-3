From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zabbix: 4.0.9 -> 4.0.11 & 4.2.3 -> 4.2.5
Date: Fri, 16 Aug 2019 01:24:43 +0000
Message-ID: <66701.c521851298@nixpkgs.nixlore.dev>
In-Reply-To: <66701@nixpkgs.nixlore.dev>
References: <66701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66701#issuecomment-521851298
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build zabbix42.agent
@GrahamcOfBorg build zabbix42.server-mysql zabbix42.server-pgsql
@GrahamcOfBorg build zabbix42.proxy-mysql zabbix42.proxy-pgsql zabbix42.proxy-sqlite
@GrahamcOfBorg build zabbix40.agent
@GrahamcOfBorg build zabbix40.server-mysql zabbix40.server-pgsql
@GrahamcOfBorg build zabbix40.proxy-mysql zabbix40.proxy-pgsql zabbix40.proxy-sqlite
