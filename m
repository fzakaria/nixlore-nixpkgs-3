From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raven: 3.4.1 -> 5.32.0
Date: Tue, 10 Jan 2017 12:50:31 +0000
Message-ID: <21683.c271567372@nixpkgs.nixlore.dev>
In-Reply-To: <21683@nixpkgs.nixlore.dev>
References: <21683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21683#issuecomment-271567372
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update breaks three packages:

```
  /nix/store/mg2553zxq5szmik9zmplldcrd3xq9njn-python2.7-raven-5.32.0.drv
  /nix/store/g7m7jrdf3ip7ip4acgs2kc4g1dhfzj11-python2.7-graphite-api-1.0.1.drv
  /nix/store/bs9f2pmznzzrd45sssn98jasg6am9zgd-python2.7-graphite-influxdb-0.3.drv
```
