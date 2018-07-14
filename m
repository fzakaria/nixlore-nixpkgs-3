From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krb5 should support the kernel keyring
Date: Sat, 14 Jul 2018 20:08:09 +0000
Message-ID: <43289.c405046829@nixpkgs.nixlore.dev>
In-Reply-To: <43289@nixpkgs.nixlore.dev>
References: <43289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43289#issuecomment-405046829
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd imagine it has something to do with kerberos being an optional dependency of curl, and curl being involved in the bootstrap, but I haven't unraveled it enough to be more precise than that.
