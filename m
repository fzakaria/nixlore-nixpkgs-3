From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: whois command doesn't show up-to-date info
Date: Mon, 04 Mar 2019 02:03:47 +0000
Message-ID: <56796.c469093414@nixpkgs.nixlore.dev>
In-Reply-To: <56796@nixpkgs.nixlore.dev>
References: <56796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56796#issuecomment-469093414
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this could just be what nameserver it is looking at. The macOS whois and Linux whois (https://github.com/rfc1036/whois). You can get the macOS version in Nixpkgs with:

```
nix-env -iA nixpkgs.darwin.adv_cmds
```
