From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dns-root-data: init at 2017-06-16
Date: Fri, 16 Jun 2017 07:38:59 +0000
Message-ID: <26613.c308956510@nixpkgs.nixlore.dev>
In-Reply-To: <26613@nixpkgs.nixlore.dev>
References: <26613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26613#issuecomment-308956510
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should put both keys in there now already, as the rollover will happen soon.  The DS records certainly are [available now](https://data.iana.org/root-anchors/root-anchors.xml), so we could use those instead.  I immediately can't see the new DNSKEY record, but maybe we can find it somewhere.
