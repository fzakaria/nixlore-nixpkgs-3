From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/security/acme: Specify SyslogIdentifier= for systemd services
Date: Fri, 22 May 2020 08:43:45 +0000
Message-ID: <86797.c632575540@nixpkgs.nixlore.dev>
In-Reply-To: <86797@nixpkgs.nixlore.dev>
References: <86797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86797#issuecomment-632575540
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this got fixed with #85428.

It definitely helps but there are still the `-pre-start`, `-start`, `-post-start`, `-reload`, `-pre-stop` and `-post-stop` suffixes in the `SYSLOG_IDENTIFIER`.
