From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ldap: remove redundant configuration options
Date: Fri, 31 Jan 2020 16:03:45 +0000
Message-ID: <78960.c580793927@nixpkgs.nixlore.dev>
In-Reply-To: <78960@nixpkgs.nixlore.dev>
References: <78960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78960#issuecomment-580793927
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the `ldap` test wasn't a good choice because apparently it is broken in `master` right now :disappointed:
I tested this change and it eliminates error messages on `nslcd.service` restart.
