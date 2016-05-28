From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install NixOS on btrfs encrypted root
Date: Sat, 28 May 2016 18:38:52 +0000
Message-ID: <15786.c222323235@nixpkgs.nixlore.dev>
In-Reply-To: <15786@nixpkgs.nixlore.dev>
References: <15786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15786#issuecomment-222323235
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You _could_ embed a key in the initial ramdisk and use that for the second LUKS unlock.
