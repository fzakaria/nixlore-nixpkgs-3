From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow setting timezone via timedatectl
Date: Fri, 07 Jul 2017 12:15:33 +0000
Message-ID: <26469.c313665438@nixpkgs.nixlore.dev>
In-Reply-To: <26469@nixpkgs.nixlore.dev>
References: <26469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26469#issuecomment-313665438
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting the timezone has a use on servers. Ignoring that use case is a bad idea. Adding support for the mobile international user is a good idea. Using `null` is a hack. Just add a flag like `imperativeTimezonemanagement` (or come up with a better name).
