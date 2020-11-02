From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.enableIPv6 is broken
Date: Mon, 02 Nov 2020 05:54:45 +0000
Message-ID: <87802.c720253373@nixpkgs.nixlore.dev>
In-Reply-To: <87802@nixpkgs.nixlore.dev>
References: <87802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87802#issuecomment-720253373
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Luis-Hebendanz check with this variant:
```
boot.kernelParams = ["ipv6.disable=1"];
```
