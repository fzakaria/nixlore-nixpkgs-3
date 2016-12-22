From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntpd: `systemctl stop` hangs
Date: Thu, 22 Dec 2016 14:23:36 +0000
Message-ID: <21357.c268809306@nixpkgs.nixlore.dev>
In-Reply-To: <21357@nixpkgs.nixlore.dev>
References: <21357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21357#issuecomment-268809306
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling `timesyncd` will disable other clients, I believe, so that's a reasonable thing to do.
