From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zabbix: init at 4.4.0 [19.09 backport]
Date: Mon, 21 Oct 2019 23:22:43 +0000
Message-ID: <71600.c544748692@nixpkgs.nixlore.dev>
In-Reply-To: <71600@nixpkgs.nixlore.dev>
References: <71600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71600#issuecomment-544748692
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build zabbix44.agent zabbix44.web
@GrahamcOfBorg build zabbix44.proxy-mysql zabbix44.proxy-pgsql zabbix44.proxy-sqlite
@GrahamcOfBorg build zabbix44.server-mysql zabbix44.server-pgsql
