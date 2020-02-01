From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [/etc/tmpfiles.d/var.conf:19] Duplicate line for path "/var/cache", ignoring.
Date: Sat, 01 Feb 2020 17:12:41 +0000
Message-ID: <78941.c581049724@nixpkgs.nixlore.dev>
In-Reply-To: <78941@nixpkgs.nixlore.dev>
References: <78941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78941#issuecomment-581049724
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can drop `/var/cache` from the locate service in that case.
