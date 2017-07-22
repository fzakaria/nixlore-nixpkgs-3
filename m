From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling TLS via `users.ldap` disables peer checking
Date: Sat, 22 Jul 2017 15:01:54 +0000
Message-ID: <27506.c317189254@nixpkgs.nixlore.dev>
In-Reply-To: <27506@nixpkgs.nixlore.dev>
References: <27506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27506#issuecomment-317189254
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know much about LDAP, but I think the in the worse case we could assert that the line is not present in the final content of the configuration file.  Still, I don't think we have any failing test case in NixOS at the moment.
