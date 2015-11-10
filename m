From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darkcoin 0.10.99.99 -> Dash 0.12.0.55
Date: Tue, 10 Nov 2015 09:30:20 +0000
Message-ID: <10772.c155368105@nixpkgs.nixlore.dev>
In-Reply-To: <10772@nixpkgs.nixlore.dev>
References: <10772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10772#issuecomment-155368105
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the binaries don't clash (I assume). The package names do, e.g.:

```
$ nix-env -qa dash
dash-0.12.0.55
dash-0.5.8
```

I suppose "dashpay" is the best alternative?
