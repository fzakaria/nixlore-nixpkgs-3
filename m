From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install NixOS on btrfs encrypted root
Date: Sat, 28 May 2016 19:12:21 +0000
Message-ID: <15786.c222324929@nixpkgs.nixlore.dev>
In-Reply-To: <15786@nixpkgs.nixlore.dev>
References: <15786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15786#issuecomment-222324929
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm, well, some LUKS operations require an existing key, so I guess you could fall prey to someone messing with your LUKS container by getting the key from the Store ...
