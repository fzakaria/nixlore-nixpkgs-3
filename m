From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zabbix:1.8 -> 4.0 | remove old packages
Date: Fri, 12 Jul 2019 12:25:20 +0000
Message-ID: <63581.c510867116@nixpkgs.nixlore.dev>
In-Reply-To: <63581@nixpkgs.nixlore.dev>
References: <63581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63581#issuecomment-510867116
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PsyanticY To follow up why this service was **not** broken I'll quote https://www.freedesktop.org/software/systemd/man/systemd.service.html:

> If the executable path is prefixed with "@", the second specified token will be passed as "argv[0]" to the executed process (instead of the actual filename), followed by the further arguments specified.
