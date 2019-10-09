From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bonded network not working on Packet.net
Date: Wed, 09 Oct 2019 22:05:13 +0000
Message-ID: <69360.c540222977@nixpkgs.nixlore.dev>
In-Reply-To: <69360@nixpkgs.nixlore.dev>
References: <69360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69360#issuecomment-540222977
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johannesloetzsch a few more questions

First of all, could you run the following command for some extra debug info for me

```
find /sys/class/net | xargs -n1 udevadm -d test-builtin net_setup_link 
```

Second of all, are you seeing this on all packet instances with bonded interfaces or just a particular instance class?
