From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zabbix:1.8 -> 4.0 | remove old packages
Date: Thu, 11 Jul 2019 22:53:19 +0000
Message-ID: <63581.c510682564@nixpkgs.nixlore.dev>
In-Reply-To: <63581@nixpkgs.nixlore.dev>
References: <63581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63581#issuecomment-510682564
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PsyanticY @matthewbauer This breaks `zabbix` for anyone who was running it on NixOS as it entirely removes `postgresql` support. Please see https://github.com/NixOS/nixpkgs/pull/63844 for a more thorough implementation which doesn't irreparable break existing installs. Also note that you dropped versions of `zabbix` which **are** supported upstream while keeping versions of zabbix which  are not.
