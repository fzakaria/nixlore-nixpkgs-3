From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [WIP] Windows Subsystem for Linux
Date: Fri, 06 Sep 2019 06:42:23 +0000
Message-ID: <63049.c528732243@nixpkgs.nixlore.dev>
In-Reply-To: <63049@nixpkgs.nixlore.dev>
References: <63049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63049#issuecomment-528732243
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why would you want to get rid of systemd? Is WSL2 not now a proper linux kernel that should support it? You can get rid of the bootloader easily: `boot.loader.initScript.enable = true;` will create a `/sbin/init` script that can be executed.
