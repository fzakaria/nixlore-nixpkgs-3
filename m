From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security.pam.usb: fix url
Date: Wed, 10 Jan 2018 13:58:00 +0000
Message-ID: <29748.c356609380@nixpkgs.nixlore.dev>
In-Reply-To: <29748@nixpkgs.nixlore.dev>
References: <29748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29748#issuecomment-356609380
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for offtopic, but is pam.usb working as of now? For me it fails because it is unable to find udisks 1.0 on DBUS, and if I add pkgs.udisks to services.dbus.packages it complains about timeouts. Is there any working setup?
