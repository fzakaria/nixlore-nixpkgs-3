From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PowerDNS Recursor: add package and service
Date: Mon, 23 Jan 2017 16:38:14 +0000
Message-ID: <22045.c274540486@nixpkgs.nixlore.dev>
In-Reply-To: <22045@nixpkgs.nixlore.dev>
References: <22045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22045#issuecomment-274540486
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know mainly general caveats and not pdns in particular.  There will be slightly higher latency in some cases, especially on cold cache; the extra CPU for validation (cryptography) tends to be negligible in practice.  The link from description claims that the root trust anchor is built in, so hopefully this simple config switch is the only needed step.
