From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add option to restrict process information to process owners
Date: Wed, 06 Apr 2016 02:49:10 +0000
Message-ID: <14372.c206092027@nixpkgs.nixlore.dev>
In-Reply-To: <14372@nixpkgs.nixlore.dev>
References: <14372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14372#issuecomment-206092027
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, it makes sense to have `systemd-remount-fs` enabled, it exists only to remount root + API file systems so that fstab options are picked up.
