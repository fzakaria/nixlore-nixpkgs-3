From: "pascalziegler" <pascalziegler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SANE module should allow editing backend configs
Date: Thu, 04 Feb 2021 16:31:30 +0000
Message-ID: <17411.c773438294@nixpkgs.nixlore.dev>
In-Reply-To: <17411@nixpkgs.nixlore.dev>
References: <17411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17411#issuecomment-773438294
X-GitHub-Login: pascalziegler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm quite new to NixOS and have quite a few difficulties installing my network scanner. With the `sane-airscan` backend and `netConf `option I can configure my scanner but get an I/O Error while scanning. On Arch Linux I configured the backend as described by @michalrus, so I used the custom module method as described in [NixosWiki](https://github.com/nixos-users/wiki/wiki/Scanners). But a `nixos-rebuild switch` produces an BadStorePath Error. Has anyone the same problem, or can someone give me some hints how to debug these errors?

The scanner I'm using is a Samsung M2885FW and my system is on version 20.09.
