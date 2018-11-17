From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prometheus bandwidth monitoring
Date: Sat, 17 Nov 2018 19:37:17 +0000
Message-ID: <50518.c439642090@nixpkgs.nixlore.dev>
In-Reply-To: <50518@nixpkgs.nixlore.dev>
References: <50518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50518#issuecomment-439642090
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I somewhat got it to work, but I get:

> Unkown module 'if_mib'

That spelling error is also a bug.

back if I visit http://127.0.0.1:9116/snmp?target=192.168.1.2
