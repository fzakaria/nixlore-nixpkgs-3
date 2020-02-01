From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [/etc/tmpfiles.d/var.conf:19] Duplicate line for path "/var/cache", ignoring.
Date: Sat, 01 Feb 2020 00:54:55 +0000
Message-ID: <78941.c580971167@nixpkgs.nixlore.dev>
In-Reply-To: <78941@nixpkgs.nixlore.dev>
References: <78941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78941#issuecomment-580971167
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mudrii can you please upload `/etc/tmpfiles.d/var.conf`? I'll probably need a list of services you have enabled too, but let's with `var.conf`.

ping @Mic92 didn't you recently enable upstream `tmpfiles` rules? While unrelated to this PR directly I am curious if we'll run into more duplicate entry errors like this... :thinking:
