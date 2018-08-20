From: "commandodev" <commandodev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: replace more ip commands
Date: Mon, 20 Aug 2018 14:47:42 +0000
Message-ID: <45383.c414342431@nixpkgs.nixlore.dev>
In-Reply-To: <45383@nixpkgs.nixlore.dev>
References: <45383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45383#issuecomment-414342431
X-GitHub-Login: commandodev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is another one as well: https://github.com/zerotier/ZeroTierOne/blob/master/osdep/ManagedRoute.cpp#L65

```
#define ZT_LINUX_IP_COMMAND "/sbin/ip"
#define ZT_LINUX_IP_COMMAND_2 "/usr/sbin/ip"
```

Worth replacing both?
