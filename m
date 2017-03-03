From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support multiple configuration files (selectable from grub)
Date: Fri, 03 Mar 2017 22:50:10 +0000
Message-ID: <23458.c284092360@nixpkgs.nixlore.dev>
In-Reply-To: <23458@nixpkgs.nixlore.dev>
References: <23458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23458#issuecomment-284092360
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For on-boot choice of configuration, look at `config.nesting.children`. For advanced sharing of parts of configuration, use the module system and look at `nixpkgs/nixos/modules/profiles/`
